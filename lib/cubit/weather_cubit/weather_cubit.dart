import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:weather_app/data/models/weather_model.dart';
import 'package:weather_app/data/services/api_services.dart';

part 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit(this.apiService) : super(WeatherInitial());
  final ApiServices apiService;
  WeatherModel ?wModel;
  String ? cityName ;

    getWeather({required String cityName}) async
    {
      try {
        emit(WeatherLoading());
        wModel = await apiService.getWeatherData(cityName: cityName);
        emit(WeatherSuccess(wModel: wModel !));
      } catch (e) {
        emit(WeatherError(message: e.toString()));
      }
    }
}

