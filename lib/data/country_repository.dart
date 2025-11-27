import '../models/country.dart';
import '../services/appwrite_service.dart';

/// Repository pour gérer les données des pays
class CountryRepository {
  final AppwriteService _appwriteService = AppwriteService();

  /// Récupérer tous les pays depuis Appwrite
  Future<List<Country>> getAllCountries() async {
    try {
      final countriesData = await _appwriteService.getCountries();

      return countriesData.map((data) {
        return Country(
          id: data['\$id'] ?? '',
          name: data['name'] ?? '',
          capital: data['capital'] ?? '',
          population: _formatPopulation(data['population']),
          area: _formatArea(data['area']),
          language: data['language'] ?? '',
          flagAsset: data['flag'] ?? 'assets/images/globe.png',
        );
      }).toList();
    } catch (e) {
      print('❌ Erreur lors de la conversion des données des pays: $e');
      return [];
    }
  }

  /// Formater la population
  String _formatPopulation(dynamic population) {
    if (population == null) return 'N/A';

    if (population is int) {
      double millions = population / 1000000;
      if (millions >= 1) {
        return '${millions.toStringAsFixed(1)} millions d\'habitants';
      } else {
        return '${(population / 1000).toStringAsFixed(0)} mille habitants';
      }
    }

    return population.toString();
  }

  /// Formater la superficie
  String _formatArea(dynamic area) {
    if (area == null) return 'N/A';

    if (area is int || area is double) {
      return '${_formatNumber(area.toInt())} km²';
    }

    return area.toString();
  }

  /// Formater un nombre avec des espaces
  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]} ',
    );
  }
}
