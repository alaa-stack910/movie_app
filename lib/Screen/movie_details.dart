// import 'package:flutter/material.dart';
// import 'package:movie_app/Provider/booking_provider.dart';
// import 'package:movie_app/Provider/movie_provider.dart';
// import 'package:movie_app/Models/movie_model.dart';
// import 'package:provider/provider.dart';

// class MovieDetails extends StatelessWidget {
//   final MovieModel movie;
//   final SeatsModel seat;
//   final TextEditingController controller;

//   MovieDetails({super.key, required this.movie, required this.seat})
//     : controller = TextEditingController(text: seat.customerName ?? '');

//   @override
//   Widget build(BuildContext context) {
//     var providerObject = context.read<BookingProvider>();
//     var providerMovieObject = context.read<MovieProvider>();

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Booking Details",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         backgroundColor: const Color(0xFF123B63),
//         foregroundColor: Colors.white,
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(20),

//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,

//           children: [
//             Row(
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(10),

//                   child: Image.network(
//                     movie.poster,
//                     width: 120,
//                     height: 160,
//                     fit: BoxFit.cover,
//                   ),
//                 ),

//                 const SizedBox(width: 20),

//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,

//                     children: [
//                       Text(
//                         movie.name,
//                         style: const TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),

//                       const SizedBox(height: 15),

//                       Row(
//                         children: [
//                           const Icon(Icons.calendar_month),
//                           const SizedBox(width: 5),
//                           Text(movie.showDate),
//                         ],
//                       ),

//                       const SizedBox(height: 10),

//                       Row(
//                         children: [
//                           const Icon(Icons.access_time),
//                           const SizedBox(width: 5),
//                           Text(movie.showTime),
//                         ],
//                       ),

//                       const SizedBox(height: 15),

//                       Text(
//                         "Seat: ${seat.seatNumber}",
//                         style: const TextStyle(fontSize: 22),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 35),

//             const Text(
//               "Booked By",
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),

//             const SizedBox(height: 10),

//             TextField(
//               controller: controller,
//               decoration: InputDecoration(
//                 labelText: "Customer Name",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 prefixIcon: const Icon(Icons.person),
//               ),
//             ),
//             SizedBox(height: 20),

//             const Text(
//               "This seat is already booked.",
//               style: TextStyle(fontSize: 16),
//             ),

//             const Spacer(),

//             SizedBox(
//               width: double.infinity,

//               child: OutlinedButton.icon(
//                 onPressed: () async {
//                   await providerObject.DeleteBook(bookingId: seat.bookingId!);

//                   await providerMovieObject.getAllMovies();

//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text("Booking Cancelled")),
//                   );

//                   Navigator.pop(context, true);
//                 },
//                 icon: const Icon(Icons.delete, color: Colors.red),
//                 label: const Text(
//                   "Cancel Booking",
//                   style: TextStyle(color: Colors.red),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 15),

//             SizedBox(
//               width: double.infinity,

//               child: ElevatedButton.icon(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF123B63),
//                 ),
//                 onPressed: () async {
//                   await providerObject.UpdateBook(
//                     bookingId: seat.bookingId!,
//                     customerName: controller.text,
//                   );

//                   await providerMovieObject.getAllMovies();

//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(
//                       content: Text("Customer Name Updated Successfully"),
//                     ),
//                   );

//                   Navigator.pop(context, true);
//                 },
//                 icon: const Icon(Icons.edit, color: Colors.white),
//                 label: const Text(
//                   "Update Name",
//                   style: TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:movie_app/Models/movie_model.dart';
import 'package:movie_app/Provider/booking_provider.dart';
import 'package:movie_app/Provider/movie_provider.dart';
import 'package:provider/provider.dart';

class MovieDetails extends StatelessWidget {
  final MovieModel movie;
  final SeatsModel seat;
  final TextEditingController controller;

  MovieDetails({super.key, required this.movie, required this.seat})
    : controller = TextEditingController(text: seat.customerName ?? '');

  @override
  Widget build(BuildContext context) {
    var providerObject = context.read<BookingProvider>();
    var providerMovieObject = context.read<MovieProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Booking Details",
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

                        Text(
                          " Seat :   ${seat.seatNumber}",
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          Text("Booked By", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 20),

          TextFormField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              hintText: "Customer Name",
              label: Text("Customer Name"),
              prefixIcon: const Icon(Icons.person),
            ),
            controller: controller,
          ),

          SizedBox(height: 20),
          SizedBox(
            height: 50,
            // width: double.infinity,

            // child: OutlinedButton.icon(
            //   onPressed: () async {
            //     await providerObject.DeleteBook(bookingId: seat.bookingId!);

            //     await providerMovieObject.getAllMovies();

            //     ScaffoldMessenger.of(context).showSnackBar(
            //       const SnackBar(content: Text("Booking Cancelled")),
            //     );

            //     Navigator.pop(context, true);
            //   },
            //   icon: const Icon(Icons.delete, color: Colors.red),
            //   label: const Text(
            //     "Cancel Booking",
            //     style: TextStyle(color: Colors.red),
            //   ),
            // ),
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () async {
                await providerObject.DeleteBook(bookingId: seat.bookingId!);
                await providerMovieObject.getAllMovies();
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text("Booking Cancelled")));
                Navigator.pop(context, true);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [Icon(Icons.delete), Text("Cancel Booking")],
              ),
            ),
          ),
          SizedBox(height: 20),

          SizedBox(
            height: 50,

            // width: double.infinity,

            // child: OutlinedButton.icon(
            //   onPressed: () async {
            //     await providerObject.DeleteBook(bookingId: seat.bookingId!);

            //     await providerMovieObject.getAllMovies();

            //     ScaffoldMessenger.of(context).showSnackBar(
            //       const SnackBar(content: Text("Booking Cancelled")),
            //     );

            //     Navigator.pop(context, true);
            //   },
            //   icon: const Icon(Icons.delete, color: Colors.red),
            //   label: const Text(
            //     "Cancel Booking",
            //     style: TextStyle(color: Colors.red),
            //   ),
            // ),
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              onPressed: () async {
                await providerObject.UpdateBook(
                  bookingId: seat.bookingId!,
                  customerName: controller.text,
                );
                await providerMovieObject.getAllMovies();
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text("Updated Booking")));
                Navigator.pop(context, true);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Icon(Icons.edit), Text("Updated Booking")],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
