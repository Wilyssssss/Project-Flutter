import 'package:app/models/cinema_models.dart';
import 'package:app/screens/home_screen.dart';
import 'package:app/screens/movie_detail_screen.dart';
import 'package:app/screens/movies_screen.dart';
import 'package:app/screens/profile_screen.dart';
import 'package:app/screens/tickets_screen.dart';
import 'package:material_ui/material_ui.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialTab;
  }

  void _goTo(int index) {
    setState(() => _index = index);
  }

  Future<void> _openMovie(Movie movie) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => MovieDetailScreen(movie: movie),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(
            onSearchTap: () => _goTo(1),
            onSeeAll: () => _goTo(1),
            onOpenMovie: _openMovie,
          ),
          MoviesScreen(onOpenMovie: _openMovie),
          TicketsScreen(onExplore: () => _goTo(1)),
          ProfileScreen(onOpenTickets: () => _goTo(2)),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: _goTo,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie_outlined),
            activeIcon: Icon(Icons.movie_rounded),
            label: 'Film',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_num_outlined),
            activeIcon: Icon(Icons.confirmation_num_rounded),
            label: 'Tiket',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
