import 'dart:convert';
import 'package:film_app/features/Add_Favorite_Page/add_favorite_page.dart'
    hide fetchFavoriteMovieIds;
import 'package:film_app/features/Settings_Page/settings.page.dart';
import 'package:film_app/features/add_favorite/add_favorite.dart';
import 'package:film_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

const String apiKey = 'eab21f1811219985043a54d51fa4ee39';

class FilmPage extends StatefulWidget {
  @override
  _FilmPageState createState() => _FilmPageState();
}

class _FilmPageState extends State<FilmPage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FilmPage()),
      );
    } else if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AddFavoritePage()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => SettingsPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,

      appBar: AppBar(
        title: Text(
          S.of(context).movie_app,
          style: TextStyle(color: colorScheme.primary, fontSize: 28),
        ),
        backgroundColor: colorScheme.surface,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            UpComing(),
            Divider(
              thickness: 2,
              indent: 16,
              endIndent: 16,
              color: colorScheme.onSurface.withOpacity(0.2),
            ),
            Popular(),
            Divider(
              thickness: 2,
              indent: 16,
              endIndent: 16,
              color: colorScheme.onSurface.withOpacity(0.2),
            ),
            TopRated(),
            SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: S.of(context).home,
            backgroundColor: colorScheme.onTertiary,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: S.of(context).favorites,
            backgroundColor: colorScheme.onTertiary,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: S.of(context).settings,
            backgroundColor: colorScheme.onTertiary,
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurface.withOpacity(0.6),
        onTap: _onItemTapped,
        backgroundColor: colorScheme.surface,
      ),
    );
  }
}

class MovieCard extends StatefulWidget {
  final Map<String, dynamic> movie;

  const MovieCard({Key? key, required this.movie}) : super(key: key);

  @override
  _MovieCardState createState() => _MovieCardState();
}

class _MovieCardState extends State<MovieCard> {
  bool _isFavorite = false;
  bool _isOnWatchlist = false;

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final sessionId = prefs.getString('session_id') ?? '';
    final accountId = prefs.getInt('account_id')?.toString() ?? '';

    if (sessionId.isNotEmpty && accountId.isNotEmpty) {
      try {
        final favoriteMovieIds = await fetchFavoriteMovieIds(
          sessionId: sessionId,
          accountId: accountId,
        );
        setState(() {
          _isFavorite = favoriteMovieIds.contains(widget.movie['id']);
        });
      } catch (e) {
        print('Favori durumu kontrol edilirken hata oluştu: $e');
      }
    }
  }

  void _showRatingDialog(BuildContext context) {
    int _selectedRating = 0;
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        final colorScheme = Theme.of(context).colorScheme;

        return AlertDialog(
          title: Text(S.of(context).give_rating),
          content: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(
                      index < _selectedRating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 30.0,
                    ),
                    onPressed: () {
                      setState(() {
                        _selectedRating = index + 1;
                      });
                    },
                  );
                }),
              );
            },
          ),
          actions: <Widget>[
            TextButton(
              child: Text(
                S.of(context).cancel,
                style: TextStyle(color: colorScheme.primary),
              ),
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
            ),
            TextButton(
              child: Text(
                S.of(context).submit_rating,
                style: TextStyle(color: colorScheme.primary),
              ),
              onPressed: () {
                if (_selectedRating > 0) {
                  print('Kullanıcı $_selectedRating yıldız verdi!');
                } else {
                  print('Lütfen bir yıldız seçin.');
                }
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _toggleFavorite() async {
    setState(() {
      _isFavorite = !_isFavorite;
    });

    final prefs = await SharedPreferences.getInstance();
    final sessionId = prefs.getString('session_id') ?? '';
    final accountId = prefs.getInt('account_id')?.toString() ?? '';

    if (sessionId.isEmpty || accountId.isEmpty) {
      print('Giriş yapılmamış. sessionId/accountId eksik.');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Favori eklemek için giriş yapmalısınız.'),
        ),
      );

      setState(() {
        _isFavorite = !_isFavorite;
      });
      return;
    }

    try {
      await addFavorite(
        sessionId: sessionId,
        accountId: accountId,
        movieId: widget.movie['id'],
        isFavorite: _isFavorite,
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AddFavoritePage()),
      );
    } catch (e) {
      print('Favori işlemi başarısız: $e');

      setState(() {
        _isFavorite = !_isFavorite;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Favori işlemi başarısız oldu: $e')),
      );
    }
  }

  void _toggleWatchlist() {
    setState(() {
      _isOnWatchlist = !_isOnWatchlist;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: 200,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.onSurface.withOpacity(0.2),
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.network(
                  'https://image.tmdb.org/t/p/w500${widget.movie['poster_path']}',
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 250,
                      color: colorScheme.onSurface.withOpacity(0.1),
                      child: Center(
                        child: Icon(
                          Icons.broken_image,
                          size: 50,
                          color: colorScheme.error,
                        ),
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: PopupMenuButton<String>(
                  icon: Icon(Icons.more_horiz, color: colorScheme.onPrimary),
                  onSelected: (String result) {
                    if (result == 'toggle_favorite') {
                      _toggleFavorite();
                    } else if (result == 'rate_movie') {
                      _showRatingDialog(context);
                    } else if (result == 'toggle_watchlist') {
                      _toggleWatchlist();
                    }
                  },
                  itemBuilder: (BuildContext context) =>
                      <PopupMenuEntry<String>>[
                        PopupMenuItem<String>(
                          value: 'toggle_favorite',
                          child: Row(
                            children: [
                              Icon(
                                _isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: colorScheme.primary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _isFavorite
                                    ? S.of(context).remove_from_favorites
                                    : S.of(context).add_to_favorites,
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'rate_movie',
                          child: Row(
                            children: [
                              Icon(
                                Icons.star_half,
                                color: colorScheme.tertiary,
                              ),
                              SizedBox(width: 8),
                              Text(S.of(context).rate_movie),
                            ],
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'toggle_watchlist',
                          child: Row(
                            children: [
                              Icon(
                                _isOnWatchlist
                                    ? Icons.check_box
                                    : Icons.check_box_outline_blank,
                                color: colorScheme.secondary,
                              ),
                              SizedBox(width: 8),
                              Text(
                                _isOnWatchlist
                                    ? S.of(context).remove_from_watchlist
                                    : S.of(context).add_to_watchlist,
                              ),
                            ],
                          ),
                        ),
                      ],
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                child: IconButton(
                  icon: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite
                        ? colorScheme.primary
                        : colorScheme.onPrimary,
                    size: 28.0,
                  ),
                  onPressed: _toggleFavorite,
                ),
              ),
              Positioned(
                bottom: -15,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colorScheme.surface.withOpacity(0.8),
                    shape: BoxShape.circle,
                    border: Border.all(color: colorScheme.onSurface, width: 2),
                  ),
                  child: Text(
                    '${(widget.movie['vote_average'] * 10).toInt()}%',
                    style: TextStyle(
                      color: (widget.movie['vote_average'] * 10).toInt() >= 70
                          ? Colors.greenAccent
                          : (widget.movie['vote_average'] * 10).toInt() >= 50
                          ? Colors.orangeAccent
                          : Colors.redAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.movie['title'] ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  ' ${S.of(context).release_date}: ${widget.movie['release_date'] ?? ''}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class UpComing extends StatefulWidget {
  @override
  _UpComingState createState() => _UpComingState();
}

class _UpComingState extends State<UpComing> {
  late Future<List<dynamic>> _upcomingMovies;

  @override
  void initState() {
    super.initState();
    _upcomingMovies = fetchMovies('upcoming');
  }

  Future<List<dynamic>> fetchMovies(String category) async {
    final url =
        'https://api.themoviedb.org/3/movie/$category?api_key=$apiKey&language=tr-TR&page=1';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return jsonData['results'];
    } else {
      throw Exception('Film verileri alınamadı!');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            S.of(context).upcoming_movies,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colorScheme.secondary,
            ),
          ),
        ),
        SizedBox(
          height: 350,
          child: FutureBuilder<List<dynamic>>(
            future: _upcomingMovies,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Hata: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text('Film bulunamadı.'));
              } else {
                final movies = snapshot.data!;
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return MovieCard(movie: movie);
                  },
                );
              }
            },
          ),
        ),
      ],
    );
  }
}

class Popular extends StatefulWidget {
  @override
  _PopularState createState() => _PopularState();
}

class _PopularState extends State<Popular> {
  late Future<List<dynamic>> _popularMovies;

  @override
  void initState() {
    super.initState();
    _popularMovies = fetchMovies('popular');
  }

  Future<List<dynamic>> fetchMovies(String category) async {
    final url =
        'https://api.themoviedb.org/3/movie/$category?api_key=$apiKey&language=tr-TR&page=1';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return jsonData['results'];
    } else {
      throw Exception('Film verileri alınamadı!');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            S.of(context).popular_movies,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colorScheme.secondary,
            ),
          ),
        ),
        FutureBuilder<List<dynamic>>(
          future: _popularMovies,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Hata: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text('Film bulunamadı.'));
            } else {
              final movies = snapshot.data!;
              return GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                  crossAxisSpacing: 1,
                  mainAxisSpacing: 8,
                ),
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  final movie = movies[index];
                  return MovieCard(movie: movie);
                },
              );
            }
          },
        ),
      ],
    );
  }
}

class TopRated extends StatefulWidget {
  @override
  _TopRatedState createState() => _TopRatedState();
}

class _TopRatedState extends State<TopRated> {
  late Future<List<dynamic>> _topRatedMovies;

  @override
  void initState() {
    super.initState();
    _topRatedMovies = fetchMovies('top_rated');
  }

  Future<List<dynamic>> fetchMovies(String category) async {
    final url =
        'https://api.themoviedb.org/3/movie/$category?api_key=$apiKey&language=tr-TR&page=1';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return jsonData['results'];
    } else {
      throw Exception('Film verileri alınamadı!');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            S.of(context).top_rated_movies,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colorScheme.secondary,
            ),
          ),
        ),
        SizedBox(
          height: 350,
          child: FutureBuilder<List<dynamic>>(
            future: _topRatedMovies,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Hata: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text('Film bulunamadı.'));
              } else {
                final movies = snapshot.data!;
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return MovieCard(movie: movie);
                  },
                );
              }
            },
          ),
        ),
      ],
    );
  }
}
