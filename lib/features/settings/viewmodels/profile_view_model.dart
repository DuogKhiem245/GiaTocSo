import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/profile.dart';
import '../repositories/profile_repository.dart';

/// Hồ sơ của người đang dùng app.
class ProfileViewModel extends Notifier<Profile> {
  @override
  Profile build() => ref.read(profileRepositoryProvider).load();

  void update({required String name, required String phone}) {
    state = state.copyWith(name: name.trim(), phone: phone.trim());
    ref.read(profileRepositoryProvider).save(state);
  }
}

final profileViewModelProvider = NotifierProvider<ProfileViewModel, Profile>(
  ProfileViewModel.new,
);
