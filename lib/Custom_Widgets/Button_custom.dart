import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ButtonCustom extends StatelessWidget {
  ButtonCustom(this.labelText, this.onTap, {super.key});
  void Function()? onTap; // دالة اختيارية يتم تمريرها
  String? labelText;
  //remove the pass labetext and ontap and make it in the code and define controller and call it without pass argument
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap, // تمرير الدالة مباشرة إلى onPressed
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 145, 12, 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      child: Text(
        labelText!,
        style: const TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }
}
/*ElevatedButton(
                onPressed: () async {
                  if (controller.text.isNotEmpty) {
                    WeatherServices services = WeatherServices();
                    List<weathermodle>? weather = await services
                        .getDailyWeather(cityName: controller.text);
                    if (weather != null && weather.isNotEmpty) {
                      // ignore: use_build_context_synchronously
                      Provider.of<WeatherProvider>(context, listen: false)
                          .fetchDailyWeather(cityName: controller.text);
                      // ignore: use_build_context_synchronously
                      Navigator.pop(context);
                    } else {
                      // ignore: use_build_context_synchronously
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text(
                                "Error: Are you sure of the name of the city?")),
                      );
                    }
                  } else {
                    // ignore: use_build_context_synchronously
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Error: City name cannot be empty!!")),
                    );
                  }
                },
                child: const Text("Search"),
              ),*/
