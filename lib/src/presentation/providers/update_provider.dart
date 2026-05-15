import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/update_service.dart';

final updateServiceProvider = Provider<UpdateService>((ref) {
  return UpdateService();
});

final updateNotifierProvider = StateNotifierProvider<UpdateNotifier, AsyncValue<UpdateInfo?>>(
  (ref) => UpdateNotifier(ref.read(updateServiceProvider)),
);

class UpdateNotifier extends StateNotifier<AsyncValue<UpdateInfo?>> {
  UpdateNotifier(this._service) : super(const AsyncValue.loading()) {
    checkForUpdates();
  }

  final UpdateService _service;

  Future<void> checkForUpdates({bool force = false}) async {
    if (!force && state is AsyncData) {
      final current = state.value;
      if (current != null) return;
    }

    state = const AsyncValue.loading();
    try {
      final latest = await _service.fetchLatestRelease();
      state = AsyncValue.data(latest);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
