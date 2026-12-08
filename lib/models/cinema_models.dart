import 'package:material_ui/material_ui.dart';

class Movie {
  const Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.rating,
    required this.duration,
    required this.ageRating,
    required this.synopsis,
    required this.director,
    required this.cast,
    required this.colors,
    required this.posterIcon,
    required this.tagline,
    required this.price,
    this.nowShowing = true,
  });

  final String id;
  final String title;
  final String genre;
  final double rating;
  final String duration;
  final String ageRating;
  final String synopsis;
  final String director;
  final String cast;
  final List<Color> colors;
  final IconData posterIcon;
  final String tagline;
  final double price;
  final bool nowShowing;
}

class Promo {
  const Promo({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.colors,
    required this.icon,
    required this.code,
  });

  final String title;
  final String subtitle;
  final String badge;
  final List<Color> colors;
  final IconData icon;
  final String code;
}

class PaymentMethod {
  const PaymentMethod({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String id;
  final String name;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class Ticket {
  const Ticket({
    required this.code,
    required this.movieTitle,
    required this.genre,
    required this.cinema,
    required this.date,
    required this.time,
    required this.seats,
    required this.total,
    required this.colors,
    required this.posterIcon,
    required this.ageRating,
    required this.paymentMethod,
  });

  final String code;
  final String movieTitle;
  final String genre;
  final String cinema;
  final String date;
  final String time;
  final List<String> seats;
  final int total;
  final List<Color> colors;
  final IconData posterIcon;
  final String ageRating;
  final String paymentMethod;
}
