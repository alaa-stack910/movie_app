// import 'package:flutter/material.dart';
// import 'package:movie_app/Custom/custom_book.dart';
// import 'package:movie_app/Provider/movie_provider.dart';
// import 'package:provider/provider.dart';
// import 'package:movie_app/Models/movie_model.dart';

// class SeatsScreen extends StatelessWidget {
//   final MovieModel movie;

//   const SeatsScreen({super.key, required this.movie});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           movie.name,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: const Color(0xFF123B63),
//         foregroundColor: Colors.white,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(15),
//         child: Column(
//           children: [
//             /// Movie Information
//             Card(
//               elevation: 5,
//               child: Padding(
//                 padding: const EdgeInsets.all(15),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(10),
//                       child: Image.network(
//                         movie.poster,
//                         width: 120,
//                         height: 160,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     const SizedBox(width: 20),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             movie.name,
//                             style: const TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(height: 20),
//                           Row(
//                             children: [
//                               const Icon(
//                                 Icons.calendar_month,
//                                 color: Color(0xFFB7791F),
//                               ),
//                               const SizedBox(width: 8),
//                               Text(
//                                 movie.showDate,
//                                 style: const TextStyle(fontSize: 16),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 15),
//                           Row(
//                             children: [
//                               const Icon(
//                                 Icons.access_time,
//                                 color: Color(0xFFB7791F),
//                               ),
//                               const SizedBox(width: 8),
//                               Text(
//                                 movie.showTime,
//                                 style: const TextStyle(fontSize: 16),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 25),

//             const Text(
//               "Select Your Seat",
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),

//             const SizedBox(height: 15),

//             Consumer<MovieProvider>(
//               builder: (context, movieProvider, child) {
//                 final moviesModel = movieProvider.movie;

//                 if (moviesModel == null) {
//                   movieProvider.getAllMovies();

//                   return const Center(child: CircularProgressIndicator());
//                 }

//                 final currentMovie = moviesModel.movie.firstWhere(
//                   (item) => item.id == movie.id,
//                 );
//                 final seats = currentMovie.seats;

//                 return Expanded(
//                   child: GridView.builder(
//                     itemCount: seats.length,
//                     gridDelegate:
//                         const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 5,
//                           crossAxisSpacing: 10,
//                           mainAxisSpacing: 10,
//                         ),
//                     itemBuilder: (context, index) {
//                       final seat = seats[index];

//                       return SeatItem(seat: seat, movie: currentMovie);
//                     },
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:movie_app/Custom/custom_book.dart';
import 'package:movie_app/Models/movie_model.dart';
import 'package:movie_app/Provider/movie_provider.dart';
import 'package:provider/provider.dart';

class SeatsScreen extends StatelessWidget {
  final MovieModel movie;

  const SeatsScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          movie.name,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Card(
            elevation: 10,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
              ),
              child: Row(
                children: [
                  Image.network(
                    width: 100,
                    height: 150,
                    movie.poster,
                    errorBuilder: (context, error, stackTrace) {
                      return Text("Not found");
                    },
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movie.name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(height: 25),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.calendar_month,
                              size: 21,
                              color: const Color.fromARGB(255, 165, 135, 1),
                            ),
                            SizedBox(width: 5),
                            Text(
                              movie.showDate,
                              style: TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.schedule,
                              size: 21,
                              color: const Color.fromARGB(255, 165, 135, 1),
                            ),
                            SizedBox(width: 5),
                            Text(
                              movie.showTime,
                              style: TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: Consumer<MovieProvider>(
              builder: (context, value, child) {
                final movieModel = value.movie;
                if (movieModel == null) {
                  value.getAllMovies();
                  return Center(child: CircularProgressIndicator());
                }

                final currenMovie = movieModel.movie.firstWhere(
                  (data) => data.id == movie.id,
                );
                final seats = currenMovie.seats;

                return GridView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: seats.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemBuilder: (context, index) {
                    final seatt = seats[index];
                    return CustomBook(movie: currenMovie, seat: seatt);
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
