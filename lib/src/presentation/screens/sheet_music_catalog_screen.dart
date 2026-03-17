import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/sheet_music_notifier.dart';
import '../providers/genres_provider.dart';
import '../providers/authors_provider.dart';
import '../../domain/entities/sheet_music.dart';
import 'sheet_music_viewer_screen.dart';

class SheetMusicCatalogScreen extends ConsumerStatefulWidget {
  const SheetMusicCatalogScreen({super.key});

  @override
  ConsumerState<SheetMusicCatalogScreen> createState() => _SheetMusicCatalogScreenState();
}

class _SheetMusicCatalogScreenState extends ConsumerState<SheetMusicCatalogScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedGenreId;
  String? _selectedAuthorId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(sheetMusicNotifierProvider.notifier).loadCatalog();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch() {
    ref.read(sheetMusicNotifierProvider.notifier).loadCatalog(
          searchQuery: _searchController.text,
          genreId: _selectedGenreId,
          authorId: _selectedAuthorId,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(sheetMusicNotifierProvider);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Sheet Music Catalog',
          style: TextStyle(color: theme.colorScheme.onSurface),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: theme.colorScheme.onSurface),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterBottomSheet(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => _onSearch(),
              style: TextStyle(color: theme.colorScheme.onSurface),
              decoration: InputDecoration(
                hintText: 'Search songs...',
                hintStyle: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                prefixIcon: Icon(Icons.search, color: theme.colorScheme.primary),
                filled: true,
                fillColor: isDarkMode 
                    ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3)
                    : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : state.failure != null
                    ? Center(child: Text(state.failure!.toString(), style: const TextStyle(color: Colors.red)))
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: state.catalog.length,
                        itemBuilder: (context, index) {
                          final item = state.catalog[index];
                          return _SongCard(
                            item: item,
                            isDarkMode: isDarkMode,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SheetMusicViewerScreen(sheetMusic: item),
                                ),
                              );
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return _FilterBottomSheet(
          selectedGenreId: _selectedGenreId,
          selectedAuthorId: _selectedAuthorId,
          onApply: (genreId, authorId) {
            setState(() {
              _selectedGenreId = genreId;
              _selectedAuthorId = authorId;
            });
            _onSearch();
            Navigator.pop(context);
          },
        );
      },
    );
  }
}

class _SongCard extends StatelessWidget {
  final SheetMusic item;
  final VoidCallback onTap;
  final bool isDarkMode;

  const _SongCard({
    required this.item, 
    required this.onTap,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      elevation: isDarkMode ? 0 : 1,
      color: isDarkMode 
          ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3)
          : theme.colorScheme.surface,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isDarkMode 
              ? Colors.white.withValues(alpha: 0.05) 
              : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(
          item.title, 
          style: TextStyle(
            color: theme.colorScheme.onSurface, 
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          [
            item.genreName,
            item.authorName,
          ].whereType<String>().where((s) => s.isNotEmpty && s.toLowerCase() != 'unknown').join(' • '),
          style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
        ),
        trailing: Icon(Icons.chevron_right, color: theme.colorScheme.primary),
      ),
    );
  }
}

class _FilterBottomSheet extends ConsumerWidget {
  final String? selectedGenreId;
  final String? selectedAuthorId;
  final Function(String?, String?) onApply;

  const _FilterBottomSheet({
    required this.selectedGenreId,
    required this.selectedAuthorId,
    required this.onApply,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final genresAsync = ref.watch(genresProvider);
    final authorsAsync = ref.watch(authorsProvider);

    String? localGenreId = selectedGenreId;
    String? localAuthorId = selectedAuthorId;

    return StatefulBuilder(
      builder: (context, setLocalState) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Filters',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              // Genre Dropdown
              genresAsync.when(
                data: (genres) => DropdownButtonFormField<String>(
                  initialValue: localGenreId,
                  dropdownColor: const Color(0xFF161B22),
                  decoration: const InputDecoration(labelText: 'Genre', labelStyle: TextStyle(color: Colors.white70)),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All Genres', style: TextStyle(color: Colors.white))),
                    ...genres.map((g) => DropdownMenuItem(value: g.id, child: Text(g.name, style: const TextStyle(color: Colors.white)))),
                  ],
                  onChanged: (val) => setLocalState(() => localGenreId = val),
                ),
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text('Error loading genres: $e', style: const TextStyle(color: Colors.red)),
              ),
              const SizedBox(height: 16),
              // Author Dropdown
              authorsAsync.when(
                data: (authors) => DropdownButtonFormField<String>(
                  initialValue: localAuthorId,
                  dropdownColor: const Color(0xFF161B22),
                  decoration: const InputDecoration(labelText: 'Author', labelStyle: TextStyle(color: Colors.white70)),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All Authors', style: TextStyle(color: Colors.white))),
                    ...authors.map((a) => DropdownMenuItem(value: a.id, child: Text(a.name, style: const TextStyle(color: Colors.white)))),
                  ],
                  onChanged: (val) => setLocalState(() => localAuthorId = val),
                ),
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text('Error loading authors: $e', style: const TextStyle(color: Colors.red)),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00D2FF),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => onApply(localGenreId, localAuthorId),
                child: const Text('Apply Filters', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
              TextButton(
                onPressed: () => onApply(null, null),
                child: const Text('Clear All', style: TextStyle(color: Colors.white70)),
              ),
            ],
          ),
        );
      },
    );
  }
}
