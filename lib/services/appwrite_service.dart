import 'package:appwrite/appwrite.dart';

/// Service Appwrite pour gérer la connexion à la base de données
class AppwriteService {
  static final AppwriteService _instance = AppwriteService._internal();
  factory AppwriteService() => _instance;
  AppwriteService._internal();

  late Client client;
  late Databases databases;

  // Configuration Appwrite (basée sur vos captures d'écran)
  static const String endpoint = 'https://cloud.appwrite.io/v1';
  static const String projectId = '6928045f0024e039d31a';
  static const String databaseId = '692804c5000853fa9508';
  static const String collectionId = 'pays_info'; // Nom de la collection visible dans l'image

  /// Initialiser le client Appwrite
  void initialize() {
    client = Client()
        .setEndpoint(endpoint)
        .setProject(projectId)
        .setSelfSigned(status: true); // Accepter les certificats auto-signés si nécessaire

    databases = Databases(client);
  }

  /// Récupérer tous les pays depuis Appwrite
  Future<List<Map<String, dynamic>>> getCountries() async {
    try {
      print('🔄 Tentative de récupération des pays...');
      print('📍 Database ID: $databaseId');
      print('📍 Collection ID: $collectionId');
      
      final response = await databases.listDocuments(
        databaseId: databaseId,
        collectionId: collectionId,
      );

      print('✅ ${response.documents.length} pays récupérés avec succès');
      return response.documents.map((doc) => doc.data).toList();
    } catch (e) {
      print('❌ Erreur lors de la récupération des pays: $e');
      
      // Message d'erreur détaillé
      if (e.toString().contains('401')) {
        print('⚠️ Erreur 401: Accès non autorisé');
        print('💡 Solution: Configurez les permissions de la collection dans Appwrite');
        print('   1. Allez dans Settings > Permissions de la collection "countries"');
        print('   2. Ajoutez "Any" avec permission "Read"');
      }
      
      return [];
    }
  }

  /// Récupérer un pays par son ID
  Future<Map<String, dynamic>?> getCountryById(String documentId) async {
    try {
      final response = await databases.getDocument(
        databaseId: databaseId,
        collectionId: collectionId,
        documentId: documentId,
      );

      return response.data;
    } catch (e) {
      print('❌ Erreur lors de la récupération du pays: $e');
      return null;
    }
  }
}
