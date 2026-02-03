import '../../models/category.dart';
import '../../models/service.dart';
import '../demo_backend/demo_backend.dart';

class CatalogRepository {
  CatalogRepository(this._backend);

  final DemoBackend _backend;

  Future<List<Category>> fetchCategories() => _backend.fetchCategories();

  Future<List<Service>> fetchServicesByCategory(String categoryId) =>
      _backend.fetchServicesByCategory(categoryId);

  Future<List<Service>> searchServices(String query) =>
      _backend.searchServices(query);
}
