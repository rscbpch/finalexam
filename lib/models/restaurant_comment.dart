enum Rating { zero, one, two, three, four, five }

extension RatingExtension on Rating {
  int get ratingNumber {
    switch (this) {
      case Rating.zero:
        return 0;
      case Rating.one:
        return 1;
      case Rating.two:
        return 2;
      case Rating.three:
        return 3;
      case Rating.four:
        return 4;
      case Rating.five:
        return 5;
    }
  }
}

class RestaurantComment {
  final int stars;
  final String feedback;

  RestaurantComment({required this.stars, required this.feedback});

  void operator [](int other) {}
}
