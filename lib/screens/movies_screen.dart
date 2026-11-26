import 'package:app/data/catalog.dart';
import 'package:app/models/cinema_models.dart';
import 'package:app/theme/app_theme.dart';
import 'package:app/widgets/movie_card.dart';
import 'package:material_ui/material_ui.dart';

const List<String> _filters = [
  'Semua',
  'Sedang Tayang',
  'Akan Datang',
  'Action',
  'Drama',
  'Horor',
  'Komedi',
  'Animasi',
];

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key, required this.onOpenMovie});

  final void Function(Movie movie) onOpenMovie;

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _filter = _filters.first;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Movie> get _results {
    var result = movies;
    if (_query.isNotEmpty) {
      result = result.where((movie) {
        return movie.title.toLowerCase().contains(_query) ||
            movie.genre.toLowerCase().contains(_query) ||
            movie.cast.toLowerCase().contains(_query);
      }).toList();
    }
    switch (_filter) {
      case 'Sedang Tayang':
        result = result.where((movie) => movie.nowShowing).toList();
        break;
      case 'Akan Datang':
        result = result.where((movie) => !movie.nowShowing).toList();
        break;
      case 'Semua':
        break;
      default:
        result = result
            .where((movie) => movie.genre.toLowerCase().contains(_filter.toLowerCase()))
            .toList();
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Jelajah Film',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Temukan film favoritmu untuk malam ini',
              style: TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value.toLowerCase().trim()),
              style: const TextStyle(color: AppColors.text, fontSize: 13),
              decoration: InputDecoration(
                hintText: 'Cari judul, genre, atau pemeran',
                hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textMuted),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.close_rounded, color: AppColors.textMuted),
                      ),
                filled: true,
                fillColor: AppColors.surface,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColors.accent),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  final selected = filter == _filter;
                  return FilterChip(
                    label: Text(filter),
                    selected: selected,
                    onSelected: (_) => setState(() => _filter = filter),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Text(
                  '${results.length} film ditemukan',
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (results.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 56),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 48,
                        color: AppColors.border,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Film tidak ditemukan',
                        style: TextStyle(color: AppColors.text, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Coba kata kunci atau filter lain',
                        style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              )
            else
              GridView.builder(
                primary: false,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: results.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 22,
                  childAspectRatio: 0.60,
                ),
                itemBuilder: (context, index) {
                  final movie = results[index];
                  return MovieGridCard(
                    movie: movie,
                    onTap: () => widget.onOpenMovie(movie),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
