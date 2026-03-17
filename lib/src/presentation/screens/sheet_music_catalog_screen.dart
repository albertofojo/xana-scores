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

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E14), // Dark background matching Pensa theme
      appBar: AppBar(
        title: const Text('Sheet Music Catalog', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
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
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search songs...',
                hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: state.isLoading
                ? const Center(child: CircularProgressIndicator(color: Color(0xFF00D2FF)))
                : state.failure != null
                    ? Center(child: Text(state.failure!.toString(), style: const TextStyle(color: Colors.red)))
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: state.catalog.length,
                        itemBuilder: (context, index) {
                          final item = state.catalog[index];
                          return _SongCard(
                            item: item,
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
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF161B22),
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

  const _SongCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withValues(alpha: 0.05),
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap,
        title: Text(item.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle: Text(
          '${item.genreName ?? "Unknown Genre"} • ${item.authorName ?? "Unknown Author"}',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
        ),
        trailing: const Icon(Icons.chevron_right, color: Color(0xFF00D2FF)),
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
