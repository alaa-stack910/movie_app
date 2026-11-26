import 'package:flutter/material.dart';
import 'package:movie_app/Models/movie_model.dart';
import 'package:movie_app/Service/booking_service.dart';

class BookingProvider extends ChangeNotifier {
  Movie? seat;
  Future<void> CreateBook({
    required String customerName,
    required int seatId,
    required int MovieId,
  }) async {
    await BookingService.createBooking(
      customerName: customerName,
      seatId: seatId,
      MovieId: MovieId,
    );
    notifyListeners();
  }

  Future<void> DeleteBook({required int bookingId}) async {
    await BookingService.DeleteBooking(bookingId: bookingId);
    notifyListeners();
  }

  Future<void> UpdateBook({
    required int bookingId,
    required String customerName,
  }) async {
    await BookingService.UpdateBooking(
      customerName: customerName,
      bookingId: bookingId,
    );
    notifyListeners();
  }
}
