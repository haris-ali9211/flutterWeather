import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather/weather.dart';
import 'package:weather_app/data/my_data.dart';

part 'weather_test_event.dart';

part 'weather_test_state.dart';

class WeatherTestBloc extends Bloc<WeatherTestEvent, WeatherTestState> {
  WeatherTestBloc() : super(WeatherTestBlocInitial()) {
    on<FetchWeatherTest>(_fetchWeatherTest);
  }

  FutureOr<void> _fetchWeatherTest(
      FetchWeatherTest event, Emitter<WeatherTestState> emit) async {
    emit(WeatherTestBlocLoading());
    try {
      WeatherFactory wf = WeatherFactory(API_KEY, language: Language.ENGLISH);

      Weather weather = await wf.currentWeatherByLocation(
          event.position.latitude, event.position.longitude);
      print(weather);
      emit(WeatherTestBlocSuccess(weather: weather));
    } catch (e) {
      emit(WeatherTestBlocError());
    }
  }
}
