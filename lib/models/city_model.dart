// lib/models/city_model.dart

class CityModel {
  final String name;
  final String province;

  const CityModel({
    required this.name,
    required this.province,
  });

  // JSON එකෙන් object එකක් හදන්න (අනාගතේ API එකක් ආවොත් ඕනෑ වෙයි)
  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      name: json['name'] ?? '',
      province: json['province'] ?? 'All',
    );
  }

  // Object එක JSON එකට convert කරන්න
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'province': province,
    };
  }

  @override
  String toString() => name;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CityModel && other.name == name;
  }

  @override
  int get hashCode => name.hashCode;
}

// ====================
// ශ්‍රී ලංකාවේ හැම city එකක්ම province එකත් එක්ක (ඔයාට ඕනෑ තරම් add කරන්න පුළුවන්!)
final List<CityModel> sriLankaCities = [
  // Western Province
  CityModel(name: "Colombo", province: "Western"),
  CityModel(name: "Gampaha", province: "Western"),
  CityModel(name: "Kalutara", province: "Western"),

  // Central Province
  CityModel(name: "Kandy", province: "Central"),
  CityModel(name: "Matale", province: "Central"),
  CityModel(name: "Nuwara Eliya", province: "Central"),

  // Southern Province
  CityModel(name: "Galle", province: "Southern"),
  CityModel(name: "Matara", province: "Southern"),
  CityModel(name: "Hambantota", province: "Southern"),

  // Northern Province
  CityModel(name: "Jaffna", province: "Northern"),
  CityModel(name: "Kilinochchi", province: "Northern"),
  CityModel(name: "Mannar", province: "Northern"),
  CityModel(name: "Vavuniya", province: "Northern"),
  CityModel(name: "Mullaitivu", province: "Northern"),

  // Eastern Province
  CityModel(name: "Batticaloa", province: "Eastern"),
  CityModel(name: "Ampara", province: "Eastern"),
  CityModel(name: "Trincomalee", province: "Eastern"),

  // North Western Province
  CityModel(name: "Kurunegala", province: "North Western"),
  CityModel(name: "Puttalam", province: "North Western"),

  // North Central Province
  CityModel(name: "Anuradhapura", province: "North Central"),
  CityModel(name: "Polonnaruwa", province: "North Central"),

  // Uva Province
  CityModel(name: "Badulla", province: "Uva"),
  CityModel(name: "Monaragala", province: "Uva"),

  // Sabaragamuwa Province
  CityModel(name: "Ratnapura", province: "Sabaragamuwa"),
  CityModel(name: "Kegalle", province: "Sabaragamuwa"),
];