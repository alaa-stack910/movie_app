// import 'package:flutter/material.dart';
// import 'package:movie_app/Models/movie_model.dart';
// import 'package:movie_app/Screen/book_seat.dart';
// import 'package:movie_app/Screen/movie_details.dart';

// class SeatItem extends StatelessWidget {
//   final SeatsModel seat;
//   final MovieModel movie;
//   const SeatItem({super.key, required this.seat, required this.movie});

//   @override
//   Widget build(BuildContext context) {
//     final bool isAvailable = seat.status.trim().toLowerCase() == 'available';

//     final Color seatColor = seat.status == "Available"
//         ? const Color(0xFFB7791F)
//         : const Color(0xFF78909C);

//     return Material(
//       color: seatColor,
//       borderRadius: BorderRadius.circular(8),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(8),
//         onTap: () {
//           if (isAvailable) {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => BookSeatPage(movie: movie, seat: seat),
//               ),
//             );
//           } else {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => MovieDetails(movie: movie, seat: seat),
//               ),
//             );
//           }
//         },
//         child: Center(
//           child: Text(
//             seat.seatNumber,
//             style: const TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

//byme
import 'package:flutter/material.dart';
import 'package:movie_app/Models/movie_model.dart';
import 'package:movie_app/Screen/book_seat.dart';
import 'package:movie_app/Screen/movie_details.dart';

class CustomBook extends StatelessWidget {
  final MovieModel movie;
  final SeatsModel seat;
  const CustomBook({super.key, required this.movie, required this.seat});

  @override
  Widget build(BuildContext context) {
    final Color colorSeat = seat.status == "Available"
        ? const Color.fromARGB(255, 146, 85, 138)
        : const Color.fromARGB(255, 107, 103, 106);
    return Material(
      borderRadius: BorderRadius.circular(20),
      color: colorSeat,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),

        onTap: () {
          if (seat.status == "Available") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BookSeatPage(movie: movie, seat: seat),
              ),
            );
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MovieDetails(movie: movie, seat: seat),
              ),
            );
          }
        },
        child: Center(
          child: Text(seat.seatNumber, style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
