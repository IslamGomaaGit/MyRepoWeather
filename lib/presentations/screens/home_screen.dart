import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/weather_cubit/weather_cubit.dart';
import 'package:weather_app/presentations/screens/search_screen.dart';
import 'package:weather_app/presentations/widgets/no_data_widget.dart';
import 'package:weather_app/presentations/widgets/weather_data_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      body: BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {

          if(state is WeatherLoading)
          {
            return Center(child: CircularProgressIndicator(),);
          }
          else if(state is WeatherSuccess)
          {
            return WeatherDataWidget(weatherModel: state.wModel);
          }
          else if(state is WeatherError)
          {
            return Center(child: Text(state.message),);
          }
          else {
            return NoDataWidget();
          }
        },
      ),


      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context){
            return SearchScreen();
          }));
        }, child: Icon(Icons.search_outlined),),
    );
  }
}
