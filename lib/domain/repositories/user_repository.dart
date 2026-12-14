import 'package:beseech/core/provider.dart';
import 'package:beseech/core/signal.dart';
import 'package:beseech/domain/models/user.dart';
import 'package:beseech/domain/models/user_entity.dart';
import 'package:beseech/domain/store.dart';
import 'package:beseech/objectbox.g.dart';

class UserRepository {
  UserRepository(Store store) : _store = store {
    final box = store.box<UserEntity>();
    var existing = box.get(UserEntity.profileId);
    if (existing == null) {
      existing = UserEntity(id: UserEntity.profileId);
      box.put(existing);
    }
    user.value = existing.toDomain();
  }

  final Store _store;
  final user = signal(User());

  Future<void> save(User value) async {
    user.value = value;
    _store.box<UserEntity>().put(UserEntity.fromDomain(value));
  }

  Future<void> reset() => save(User());

  void dispose() {}
}

final userRepositoryProvider = provider(
  (c) => UserRepository(c(storeProvider)),
);