class MovieModel {
  final int id;
  final String name;
  final String poster;
  final String showDate;
  final String showTime;
  final List<SeatsModel> seats;

  new({
    required this.id,
    required this.name,
    required this.poster,
    required this.showDate,
    required this.showTime,
    required this.seats,
  });
}

class SeatsModel {
  final int seatId;
  final int? bookingId;

  final String seatNumber;
  final String status;
  final String? customerName;

  new({
    required this.seatId,
    required this.bookingId,
    required this.seatNumber,
    required this.status,
    required this.customerName,
  });
}

class Movie {
  final List<MovieModel> movie;

  new({required this.movie});
  factory Movie.fromJson(Map<String, dynamic> json) {
    final temp = json["data"]
        .map<MovieModel>(
          (data) => MovieModel(
            id: data["id"] ?? 0,
            name: data["name"] ?? "",
            poster: data["poster"] ?? "",
            showDate: data["showDate"] ?? "",
            showTime: data["showTime"] ?? "",
            seats: data["seats"]
                .map<SeatsModel>(
                  (seat) => SeatsModel(
                    seatId: seat["seatId"] ?? 0,
                    bookingId: seat["bookingId"] ?? 0,
                    seatNumber: seat["seatNumber"] ?? "",
                    status: seat["status"] ?? "",
                    customerName: seat["customerName"] ?? "",
                  ),
                )
                .toList(),
          ),
        )
        .toList();
    return Movie(movie: temp);
  }
}
