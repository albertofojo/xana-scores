import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/song.dart';
import '../../models/genre.dart';
import '../../models/author.dart';
import '../../services/sheet_music_service.dart';
import '../theme/colors.dart';
import 'score_viewer_screen.dart';
import '../../utils/theme_notifier.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final SheetMusicService _sheetMusicService = SheetMusicService();
  late Future<List<Song>> _songsFuture;
  
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  
  String? _selectedGenreId;
  String? _selectedAuthorId;
  
  List<Genre> _genres = [];
  List<Author> _authors = [];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
    _refreshSongs();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    try {
      final results = await Future.wait([
        _sheetMusicService.fetchGenres(),
        _sheetMusicService.fetchAuthors(),
      ]);
      setState(() {
        _genres = results[0] as List<Genre>;
        _authors = results[1] as List<Author>;
      });
    } catch (e) {
      debugPrint('Erro cargando datos iniciais: $e');
    }
  }

  void _refreshSongs() {
    setState(() {
      _songsFuture = _sheetMusicService.fetchSongs(
        searchQuery: _searchController.text,
        genreId: _selectedGenreId,
        authorId: _selectedAuthorId,
      );
    });
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _refreshSongs();
    });
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _FilterBottomSheet(
        genres: _genres,
        authors: _authors,
        selectedGenreId: _selectedGenreId,
        selectedAuthorId: _selectedAuthorId,
        onApply: (genreId, authorId) {
          setState(() {
            _selectedGenreId = genreId;
            _selectedAuthorId = authorId;
          });
          _refreshSongs();
        },
        onClear: () {
          setState(() {
            _selectedGenreId = null;
            _selectedAuthorId = null;
          });
          _refreshSongs();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorar Repertorio'),
        centerTitle: true,
        actions: [
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeNotifier,
            builder: (context, mode, _) {
              final isDark = mode == ThemeMode.dark || 
                (mode == ThemeMode.system && MediaQuery.of(context).platformBrightness == Brightness.dark);
              return IconButton(
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                onPressed: () {
                  HapticFeedback.selectionClick();
                  themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
                },
              );
            },
          ),
          IconButton(
            icon: Badge(
              isLabelVisible: _selectedGenreId != null || _selectedAuthorId != null,
              child: const Icon(Icons.filter_list),
            ),
            onPressed: () {
              HapticFeedback.lightImpact();
              _showFilterSheet();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Buscar por título...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          _searchController.clear();
                          _refreshSongs();
                        },
                      )
                    : null,
                filled: true,
                fillColor: isDark ? PensaColors.surfaceDark : PensaColors.surfaceLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          if (_selectedGenreId != null || _selectedAuthorId != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    if (_selectedGenreId != null)
                      _ActiveFilterChip(
                        label: _genres.firstWhere((g) => g.id == _selectedGenreId).name,
                        onDeleted: () {
                          setState(() => _selectedGenreId = null);
                          _refreshSongs();
                        },
                      ),
                    if (_selectedAuthorId != null)
                      _ActiveFilterChip(
                        label: _authors.firstWhere((a) => a.id == _selectedAuthorId).name,
                        onDeleted: () {
                          setState(() => _selectedAuthorId = null);
                          _refreshSongs();
                        },
                      ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: FutureBuilder<List<Song>>(
              future: _songsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: PensaColors.smartBlue,
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline, size: 60, color: Colors.red),
                          const SizedBox(height: 16),
                          Text(
                            'Erro ao cargar o repertorio',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            snapshot.error.toString(),
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: _refreshSongs,
                            child: const Text('Reintentar'),
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 64, color: isDark ? Colors.white24 : Colors.black12),
                        const SizedBox(height: 16),
                        const Text('Non se atoparon cancións con eses criterios.'),
                      ],
                    ),
                  );
                }

                final songs = snapshot.data!;

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: songs.length,
                  itemBuilder: (context, index) {
                    final song = songs[index];
                    return _SongCard(song: song);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ActiveFilterChip extends StatelessWidget {
  final String label;
  final VoidCallback onDeleted;

  const _ActiveFilterChip({required this.label, required this.onDeleted});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0, bottom: 8.0),
      child: Chip(
        label: Text(label, style: const TextStyle(fontSize: 12)),
        onDeleted: onDeleted,
        deleteIcon: const Icon(Icons.close, size: 14),
        backgroundColor: PensaColors.smartBlue.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        side: BorderSide(color: PensaColors.smartBlue.withValues(alpha: 0.2)),
      ),
    );
  }
}

class _SongCard extends StatelessWidget {
  final Song song;

  const _SongCard({required this.song});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isDark ? Colors.white10 : Colors.black12,
          width: 1,
        ),
      ),
      color: isDark ? PensaColors.surfaceDark : PensaColors.surfaceLight,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          HapticFeedback.mediumImpact();
          // Task criteria: print ID to console
          debugPrint('Tapped song ID: ${song.id}');
          // Navigation to Score Viewer
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ScoreViewerScreen(song: song),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: PensaColors.smartBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.music_note,
                  color: PensaColors.smartBlue,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      song.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (song.genre != null)
                          _MetadataTag(
                            text: song.genre!.name,
                            color: PensaColors.softCyan,
                          ),
                        if (song.genre != null && song.author != null)
                          const SizedBox(width: 8),
                        if (song.author != null)
                          Expanded(
                            child: Text(
                              song.author!.name,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: isDark 
                                    ? PensaColors.textSecondaryDark 
                                    : PensaColors.textSecondaryLight,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: PensaColors.textSecondaryLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterBottomSheet extends StatefulWidget {
  final List<Genre> genres;
  final List<Author> authors;
  final String? selectedGenreId;
  final String? selectedAuthorId;
  final Function(String?, String?) onApply;
  final VoidCallback onClear;

  const _FilterBottomSheet({
    required this.genres,
    required this.authors,
    this.selectedGenreId,
    this.selectedAuthorId,
    required this.onApply,
    required this.onClear,
  });

  @override
  State<_FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<_FilterBottomSheet> {
  String? _genreId;
  String? _authorId;

  @override
  void initState() {
    super.initState();
    _genreId = widget.selectedGenreId;
    _authorId = widget.selectedAuthorId;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? PensaColors.backgroundDark : PensaColors.backgroundLight,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(24, 12, 24, MediaQuery.of(context).padding.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.black12,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Filtros Avanzados', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () {
                  HapticFeedback.lightImpact();
                  widget.onClear();
                  Navigator.pop(context);
                },
                child: const Text('Limpar todo'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          _buildFilterSection('Xénero', 
            DropdownButtonFormField<String>(
              initialValue: _genreId,
              isExpanded: true,
              hint: const Text('Calquera xénero'),
              decoration: _inputDecoration(isDark),
              items: [
                const DropdownMenuItem<String>(value: null, child: Text('Todos os xéneros')),
                ...widget.genres.map((g) => DropdownMenuItem(value: g.id, child: Text(g.name))),
              ],
              onChanged: (val) => setState(() => _genreId = val),
            ),
          ),
          
          const SizedBox(height: 16),
          
          _buildFilterSection('Autor / Compilador', 
            DropdownButtonFormField<String>(
              initialValue: _authorId,
              isExpanded: true,
              hint: const Text('Calquera autor'),
              decoration: _inputDecoration(isDark),
              items: [
                const DropdownMenuItem<String>(value: null, child: Text('Todos os autores')),
                ...widget.authors.map((a) => DropdownMenuItem(value: a.id, child: Text(a.name))),
              ],
              onChanged: (val) => setState(() => _authorId = val),
            ),
          ),
          
          const SizedBox(height: 32),
          
          ElevatedButton(
            onPressed: () {
              HapticFeedback.mediumImpact();
              widget.onApply(_genreId, _authorId);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: PensaColors.smartBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Aplicar Filtros', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection(String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 8),
        child,
      ],
    );
  }

  InputDecoration _inputDecoration(bool isDark) {
    return InputDecoration(
      filled: true,
      fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
    );
  }
}

class _MetadataTag extends StatelessWidget {
  final String text;
  final Color color;

  const _MetadataTag({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
