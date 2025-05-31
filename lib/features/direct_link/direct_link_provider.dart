import 'package:fanshinelatest/features/direct_link/direct_link_model.dart';
import 'package:fanshinelatest/features/direct_link/direct_link_repo.dart';
import 'package:flutter/material.dart';
import 'package:fanshinelatest/common/enums/data_source_enum.dart';
import 'package:fanshinelatest/data/datasource/local/cache_response.dart';
import 'package:fanshinelatest/helper/data_sync_provider.dart';

class DirectLinkProvider extends ChangeNotifier {
  final DirectLinkRepo? directLinkRepo;
  DirectLinkProvider({required this.directLinkRepo});

  List<DirectLinkModel>? _directLinkList;
  List<DirectLinkModel>? get directLinkList => _directLinkList;

  Future<void> getDirectLinks(bool reload) async {
    if (_directLinkList == null || reload) {
      DataSyncProvider.fetchAndSyncData(
        fetchFromLocal: () => directLinkRepo!.getDirectLinks<CacheResponseData>(source: DataSourceEnum.local),
        fetchFromClient: () => directLinkRepo!.getDirectLinks(source: DataSourceEnum.client),
        onResponse: (data, _) {
          _directLinkList = (data as List<dynamic>).map((e) => DirectLinkModel.fromJson(e)).toList();
          notifyListeners();
        }
      );
    }
  }
}
