import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';

import '../models/family_event.dart';
import '../repositories/event_repository.dart';

/// Các sự kiện của gia tộc, sắp theo ngày.
class EventsViewModel extends Notifier<List<FamilyEvent>> {
  @override
  List<FamilyEvent> build() => ref.read(eventRepositoryProvider).events();

  /// Thêm sự kiện mới, hoặc thay sự kiện cũ cùng id.
  void save(FamilyEvent event) => state = [
    for (final item in state)
      if (item.id != event.id) item,
    event,
  ]..sort((a, b) => a.start.compareTo(b.start));
}

final eventsViewModelProvider =
    NotifierProvider<EventsViewModel, List<FamilyEvent>>(EventsViewModel.new);

/// Các sự kiện chưa diễn ra.
final upcomingEventsProvider = Provider(
  (ref) => [
    for (final event in ref.watch(eventsViewModelProvider))
      if (event.start.daysLeft >= 0) event,
  ],
);

/// Lễ giỗ sắp tới của một người, tìm theo tên có trong tiêu đề sự kiện.
final anniversaryProvider = Provider.family<FamilyEvent?, String>(
  (ref, name) => ref
      .watch(upcomingEventsProvider)
      .where(
        (event) =>
            event.type == EventType.anniversary && event.title.contains(name),
      )
      .firstOrNull,
);
