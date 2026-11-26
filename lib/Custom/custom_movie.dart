import 'package:flutter/material.dart';
import 'package:movie_app/Models/movie_model.dart';
import 'package:movie_app/Screen/seats_screen.dart';

class CustomMovie extends StatelessWidget {
  final MovieModel movie;
  const CustomMovie({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SeatsScreen(movie: movie)),
        );
      },
      child: Card(
        elevation: 5,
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    movie.name,
                    style: TextStyle(fontWeight: .bold, fontSize: 20),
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

                    Text(movie.showDate, style: TextStyle(fontSize: 13)),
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

                    Text(movie.showTime, style: TextStyle(fontSize: 13)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
