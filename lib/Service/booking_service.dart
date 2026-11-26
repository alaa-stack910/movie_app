import 'package:dio/dio.dart';

class BookingService {
  static Dio dio = Dio();
  static Future<void> createBooking({
    required String customerName,
    required int seatId,
    required int MovieId,
  }) async {
    try {
      await dio.post(
        "https://apimovie.runasp.net/api/Bookings",
        data: {
          "seatId": seatId,
          "CustomerName": customerName,
          "movieId": MovieId,
        },
      );
    } on DioException catch (error) {
      throw Exception(error.message);
    } on Exception catch (error) {
      throw Exception(error.toString());
    }
  }

  static Future<void> UpdateBooking({
    required String customerName,
    required int bookingId,
  }) async {
    try {
      await dio.put(
        "https://apimovie.runasp.net/api/Bookings/$bookingId",
        data: {"CustomerName": customerName},
      );
    } on DioException catch (error) {
      throw Exception(error.message);
    } on Exception catch (error) {
      throw Exception(error.toString());
    }
  }

  static Future<void> DeleteBooking({required int bookingId}) async {
    try {
      await dio.delete("https://apimovie.runasp.net/api/Bookings/$bookingId");
    } on DioException catch (error) {
      throw Exception(error.message);
    } on Exception catch (error) {
      throw Exception(error.toString());
    }
  }
}
