import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';

const Movie testMovie1 = Movie(
  id: 'phantom',
  title: 'The Phantom of the Opera',
  synopsis: 'Test',
  ageRating: '12A',
  runtime: '100m',
  screeningTime: '19:00',
  ticketPrice: 6.00,
  posterImagePath: 'test.png',
);

const Movie testMovie2 = Movie(
  id: 'halloween',
  title: 'Halloween 1978',
  synopsis: 'Test',
  ageRating: '15',
  runtime: '100m',
  screeningTime: '20:00',
  ticketPrice: 6.00,
  posterImagePath: 'test.png',
);

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  group('BasketRepository tests', () {
    test('starts with empty basket and zero totals', () {
      final BasketRepository basket = BasketRepository.instance;
      expect(basket.getItems().length, 0);
      expect(basket.getTotalTickets(), 0);
      expect(basket.totalItemCount, 0);
      expect(basket.getSubtotal(), 0.0);
      expect(basket.getServiceCharge(), 0.0);
      expect(basket.getTotalDue(), 0.0);
    });

    test('adds items and calculates subtotal and service charge correctly', () {
      final BasketRepository basket = BasketRepository.instance;

      // 2 Phantom tickets (£12) + 3 Halloween tickets (£18) = £30 subtotal
      const BasketItem item1 = BasketItem(movie: testMovie1, quantity: 2);
      const BasketItem item2 = BasketItem(movie: testMovie2, quantity: 3);

      basket.addItem(item1);
      basket.addItem(item2);

      expect(basket.getItems().length, 2);
      expect(basket.getTotalTickets(), 5);
      expect(basket.totalItemCount, 5);
      expect(basket.getSubtotal(), 30.0);
      expect(basket.getServiceCharge(), 4.00);
      expect(basket.getTotalDue(), 34.00);
    });

    test('removes items correctly', () {
      final BasketRepository basket = BasketRepository.instance;
      const BasketItem item = BasketItem(movie: testMovie1, quantity: 1);

      basket.addItem(item);
      expect(basket.getItems().length, 1);

      basket.removeItem(0);
      expect(basket.getItems().length, 0);
      expect(basket.getTotalDue(), 0.0);
    });
  });
}
