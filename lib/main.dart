import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/counter_cbit/counter_cubit.dart';
import 'package:weather_app/cubit/weather_cubit/weather_cubit.dart';
import 'package:weather_app/data/services/api_services.dart';
import 'package:weather_app/presentations/screens/home_screen.dart';

import 'presentations/screens/counter_screen.dart';



void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit(ApiServices(Dio())),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
          home: HomeScreen()
      ),
    );
  }
}
