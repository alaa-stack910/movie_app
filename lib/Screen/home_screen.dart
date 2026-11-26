import 'package:flutter/material.dart';
import 'package:movie_app/Custom/custom_movie.dart';
import 'package:movie_app/Provider/movie_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Movie",
          style: TextStyle(
            color: Colors.white,
            fontWeight: .bold,
            fontSize: 35,
          ),
        ),
        backgroundColor: Colors.teal,
      ),
      body: Consumer<MovieProvider>(
        builder: (context, value, child) {
          final data = value.movie?.movie;
          if (data == null) {
            value.getAllMovies();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemBuilder: (context, index) {
                return CustomMovie(movie: data[index]);
              },
              itemCount: data.length,
            );
          }
        },
      ),
    );
  }
}
