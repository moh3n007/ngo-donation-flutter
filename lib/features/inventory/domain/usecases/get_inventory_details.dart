import '../../../../core/domain/domain.dart';
import '../entities/inventory_item.dart';
import '../repositories/inventory_repository.dart';

final class GetInventoryDetailsParams {
  const GetInventoryDetailsParams({required this.id});

  final int id;
}

final class GetInventoryDetails {
  const GetInventoryDetails(this._repository);

  final InventoryRepository _repository;

  Future<AppResult<InventoryItem>> call(GetInventoryDetailsParams params) {
    return _repository.getInventoryItem(params.id);
  }
}
