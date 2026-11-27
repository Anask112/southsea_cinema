import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class MovieListing extends StatefulWidget {
  const MovieListing({super.key});

  @override
  State<MovieListing> createState() => _MovieListingState();
}

class _MovieListingState extends State<MovieListing> {
  int _ticketQuantity = 0;
  String _feedbackMessage = "";

  final Movie _currentMovie = const Movie(
    id: 'catch-me',
    title: 'Catch Me If You Can',
    synopsis: 'Test',
    ageRating: 'PG-13',
    runtime: '141m',
    screeningTime: '19:00',
    ticketPrice: 15.00,
    posterImagePath: 'test.png',
  );

  // 4. REPLACE YOUR _addToOrder METHOD WITH THIS:
  void _addToOrder() {
    if (_ticketQuantity > 0) {
      final BasketItem item = BasketItem(
        movie: _currentMovie,
        quantity: _ticketQuantity,
      );
      BasketRepository.instance.addItem(item);
      setState(() {
        _feedbackMessage =
            "Added $_ticketQuantity tickets for ${_currentMovie.title} to basket";
      });
    } else {
      setState(() {
        _feedbackMessage = "Please select at least 1 ticket";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle, style: cinemaHeaderStyle),
      ),
      drawer: const NavDrawer(),
      body: Container(
        color: cinemaBackground,
        child: Column(
          children: [
            Text("catch me if you can"),
            Text(
                "After repeatedly getting into trouble a student decided to leave his hometown in search for everything he ever wanted in life through fake checks and becoming a con"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Runtime: 141m"),
                Text("Age rating: PG-13"),
                Text("Ticket price: £15"),
              ],
            ),
            DropdownMenu<int>(
              initialSelection: 0,
              onSelected: (int? value) {
                if (value != null) {
                  setState(() {
                    _ticketQuantity = value;
                  });
                }
              },
              dropdownMenuEntries: [
                DropdownMenuEntry(value: 0, label: '0 tickets'),
                DropdownMenuEntry(value: 1, label: '1 ticket'),
                DropdownMenuEntry(value: 2, label: '2 tickets'),
                DropdownMenuEntry(value: 3, label: '3 tickets'),
                DropdownMenuEntry(value: 4, label: '4 tickets'),
                DropdownMenuEntry(value: 5, label: '5 tickets'),
              ],
            ),
            PrimaryButton(
              label: 'Add to order',
              onPressed: _addToOrder,
            ),
            Text(_feedbackMessage),
          ],
        ),
      ),
    );
  }
}
