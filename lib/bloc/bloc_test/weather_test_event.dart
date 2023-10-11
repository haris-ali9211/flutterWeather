part of 'weather_test_bloc.dart';

abstract class WeatherTestEvent extends Equatable {
  const WeatherTestEvent();

  @override
  List<Object> get props => [];
}

class FetchWeatherTest extends WeatherTestEvent {
  const FetchWeatherTest(this.position);

  final Position position;

  List<Object> get props => [position];
}
