import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/weather_cubit/weather_cubit.dart';
import 'package:weather_app/data/models/weather_model.dart';

class WeatherDataWidget extends StatelessWidget {
  final WeatherModel weatherModel;
  const WeatherDataWidget({super.key, required this.weatherModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors:
        [
          weatherModel.getThemeColor(),
          weatherModel.getThemeColor()[300]!,
          weatherModel.getThemeColor()[100]!,
        ],
        begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        )
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(BlocProvider.of<WeatherCubit>(context).cityName!,style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
          Text("Updated At : ${weatherModel.time.hour.toString()} : ${weatherModel.time.minute.toString()}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(width: 100, child: Image.asset(weatherModel.getImage())),
              Text("${weatherModel.avg.toString()} C",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
              Column(
                children: [
                  Text("minTemp : ${weatherModel.min.toString()} C",style: TextStyle(fontSize: 15),),
                  Text("maxTemp : ${weatherModel.max.toString()} C",style: TextStyle(fontSize: 15),),
                ],
              ),
            ],
          ),
          Text(weatherModel.stateName,style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
        ],
      ),
    );
  }
}
