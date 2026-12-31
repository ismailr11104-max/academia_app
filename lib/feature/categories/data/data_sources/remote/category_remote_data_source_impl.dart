import 'package:academia_app/core/constants/collection_names.dart';
import 'package:academia_app/core/services/network/firestore_database_client.dart';
import 'package:academia_app/feature/categories/data/data_sources/remote/category_remote_data_source.dart';
import 'package:academia_app/feature/categories/data/model/category_model.dart';

class CategoryRemoteDataSourceImpl implements CategoryRemoteDataSource {
  final FirestoreDatabaseClient _databaseClient;

  CategoryRemoteDataSourceImpl(this._databaseClient);

  @override
  Future<List<CategoryModel>> getCategories() async {
    final response = await _databaseClient.getDocuments(
      collection: CollectionNames.categories,
      whereField: 'isActive',
      isEqualTo: true,
    );

    return response.map((json) => CategoryModel.fromJson(json)).toList();
  }
}
