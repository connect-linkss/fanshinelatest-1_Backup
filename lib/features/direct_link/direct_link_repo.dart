import 'package:fanshinelatest/common/enums/data_source_enum.dart';
import 'package:fanshinelatest/common/reposotories/data_sync_repo.dart';
import 'package:fanshinelatest/common/models/api_response_model.dart';
import 'package:fanshinelatest/utill/app_constants.dart';

class DirectLinkRepo extends DataSyncRepo {
  DirectLinkRepo({required super.dioClient, required super.sharedPreferences});

  Future<ApiResponseModel<T>> getDirectLinks<T>({required DataSourceEnum source}) async {
    return await fetchData<T>(AppConstants.directLinkUri, source);
  }
}
