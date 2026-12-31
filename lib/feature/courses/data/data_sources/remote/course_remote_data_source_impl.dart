import 'package:academia_app/core/constants/collection_names.dart';
import 'package:academia_app/core/services/network/firestore_database_client.dart';
import 'package:academia_app/feature/courses/data/data_sources/remote/course_remote_data_source.dart';
import 'package:academia_app/feature/courses/data/models/course_model.dart';

class CourseRemoteDataSourceImpl implements CourseRemoteDataSource {
  final FirestoreDatabaseClient _databaseClient;

  CourseRemoteDataSourceImpl(this._databaseClient);

  @override
  Future<List<CourseModel>> getCourses() async {
    final documents = await _databaseClient.getDocuments(
      collection: CollectionNames.courses,
      whereField: 'isPublished',
      isEqualTo: true,
      orderBy: 'createdAt',
      descending: true,
    );

    return documents.map((document) => CourseModel.fromMap(document)).toList();
  }
}
