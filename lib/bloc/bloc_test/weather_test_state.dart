part of 'weather_test_bloc.dart';

class WeatherTestState extends Equatable {
  @override
  List<Object?> get props => [];
}

class WeatherTestBlocInitial extends WeatherTestState {}

class WeatherTestBlocLoading extends WeatherTestState {}
class WeatherTestBlocError extends WeatherTestState {}
class WeatherTestBlocSuccess extends WeatherTestState {
  final Weather weather;

  WeatherTestBlocSuccess({required this.weather});

  @override
  List<Object> get props => [weather];
}
