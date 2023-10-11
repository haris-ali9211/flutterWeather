import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather/weather.dart';
import 'package:weather_app/data/my_data.dart';

part 'weather_event.dart';

part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherBloc() : super(WeatherBlocInitial()) {
    on<FetchWeather>((event, emit) async {
      emit(WeatherBlocLoading());
      try {
        WeatherFactory wf = WeatherFactory(API_KEY,
            language: Language.ENGLISH);

        Position postion = await Geolocator.getCurrentPosition();

        Weather weather = await wf.currentWeatherByLocation(
            postion.latitude, postion.longitude);

        emit(WeatherBlocSuccess(weather));
      } catch (e) {
        emit(WeatherBlocError());
      }
    });
  }
}
