// Modèle de données pour un pays
class Country {
  final String id;
  final String name;
  final String capital;
  final String population;
  final String area;
  final String language;
  final String flagAsset;

  Country({
    required this.id,
    required this.name,
    required this.capital,
    required this.population,
    required this.area,
    required this.language,
    required this.flagAsset,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      capital: json['capital'] ?? '',
      population: json['population'] ?? '',
      area: json['area'] ?? '',
      language: json['language'] ?? '',
      flagAsset: json['flagAsset'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'capital': capital,
      'population': population,
      'area': area,
      'language': language,
      'flagAsset': flagAsset,
    };
  }
}
