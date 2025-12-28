import 'package:flutter/cupertino.dart';

class NoDataWidget extends StatelessWidget {
  const NoDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("There is no weather data", style: TextStyle(fontSize: 30),),
          Text("Start searching now", style: TextStyle(fontSize: 30),),
        ],
      ),
    );
  }
}
