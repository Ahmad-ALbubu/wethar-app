import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wethar/Custom_Widgets/SnackBar_custom.dart';
import 'package:wethar/Provider/providers.dart';
import 'package:wethar/services/modles.dart';
import 'package:wethar/services/weather_services.dart';

// ignore: must_be_immutable
class TextfiledCustom extends StatelessWidget {
  final TextEditingController controller = TextEditingController();
  final Future<void> Function(String cityName) onSearch;

  TextfiledCustom({super.key, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: TextField(
        controller: controller,
        onSubmitted: (data) async {
          if (data.isNotEmpty) {
            try {
              await onSearch(data);
            } catch (e) {
              SnackbarCustom("Error: Are you sure of the name of the city?");
            }
          } else {
            SnackbarCustom("Error: City name cannot be empty!!");
          }
        },
        decoration: InputDecoration(
          fillColor: Colors.white, // Sets the background color to white
          filled: true, // Enables the fill color
          hintText: "Search City",
          hintStyle: const TextStyle(
              color: Colors.grey), // Hint text color for contrast
          prefixIcon:
              const Icon(Icons.search, color: Colors.grey), // Icon color
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32),
            borderSide: const BorderSide(color: Colors.grey), // Border color
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32),
            borderSide:
                const BorderSide(color: Colors.blue), // Focused border color
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32),
            borderSide:
                const BorderSide(color: Colors.grey), // Enabled border color
          ),
        ),
        style: const TextStyle(color: Colors.black), // Text color for input
      ),
    );
  }
}
