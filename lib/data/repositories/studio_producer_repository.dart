import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/producer_model.dart';
import 'package:my_new_app/data/models/studio_model.dart';

enum ProducerSortMode { match, near, region }

class ProducerChatRepository {
  const new();

  List<ProducerModel> getProducers(ProducerSortMode sort) {
    final list = List<ProducerModel>.from(NaariSeedData.producers);
    switch (sort) {
      case ProducerSortMode.match:
        break;
      case ProducerSortMode.near:
        list.sort((a, b) => a.km.compareTo(b.km));
      case ProducerSortMode.region:
        list.sort((a, b) {
          final cmp = a.region.compareTo(b.region);
          return cmp != 0 ? cmp : a.km.compareTo(b.km);
        });
    }
    return list.take(3).toList();
  }

  ProducerModel findProducer(String? id) {
    return NaariSeedData.producers.firstWhere(
      (p) => p.id == id,
      orElse: () => NaariSeedData.producers.first,
    );
  }
}

class StudioRepository {
  const new();

  List<StudioModel> getStudios() => NaariSeedData.studios;

  StudioModel findStudio(String? id) {
    return NaariSeedData.studios.firstWhere(
      (s) => s.id == id,
      orElse: () => NaariSeedData.studios.first,
    );
  }
}
