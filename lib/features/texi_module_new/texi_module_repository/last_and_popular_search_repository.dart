import 'package:sixam_mart/features/texi_module_new/domain/models/last_and_popular_search_model.dart';

class LastSearchRepository {
  static final List<LastSearchModel> lastSearch = [
    LastSearchModel(carName: 'Toyota'),
    LastSearchModel(carName: 'Land Cruiser'),
    LastSearchModel(carName: 'X Lancer'),
  ];

  List<LastSearchModel> getLastSearch() {
    return lastSearch;
  }
}

class PopularSearchRepository {
  static final List<PopularSearchModel> popularSearch = [
    PopularSearchModel(carName: 'BMW E Series'),
    PopularSearchModel(carName: 'Toyota Hiace'),
    PopularSearchModel(carName: 'Microbus'),
    PopularSearchModel(carName: 'Mini Van'),
    PopularSearchModel(carName: 'Prius'),
    PopularSearchModel(carName: 'Bluebird'),
  ];

  List<PopularSearchModel> getPopularSearch() {
    return popularSearch;
  }
}
