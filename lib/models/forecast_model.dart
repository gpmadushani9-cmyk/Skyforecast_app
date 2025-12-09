class ForecastModel {
  final String date;
  final double temp;
  final String condition;
  final String icon;

  ForecastModel({
    required this.date,
    required this.temp,
    required this.condition,
    required this.icon,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    return ForecastModel(
      date: json['dt_txt'],
      temp: (json['main']['temp'] as num).toDouble(),
      condition: json['weather'][0]['main'],
      icon: json['weather'][0]['icon'],
    );
  }
}