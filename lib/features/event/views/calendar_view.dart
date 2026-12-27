// Screen 18 – Lịch gia tộc.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/core/utils/lunar_calendar.dart';
import 'package:gia_toc_so/features/settings/models/app_settings.dart';
import 'package:gia_toc_so/features/settings/viewmodels/settings_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_tab_page.dart';
import 'package:gia_toc_so/shared/widgets/section_header.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/family_event.dart';
import '../viewmodels/events_view_model.dart';
import 'create_event_view.dart';
import 'widgets/event_card.dart';
import 'widgets/event_labels.dart';
import 'widgets/month_bar.dart';
import 'widgets/month_grid.dart';

class CalendarView extends ConsumerStatefulWidget {
  const CalendarView({super.key});

  @override
  ConsumerState<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends ConsumerState<CalendarView> {
  DateTime _selected = DateTime.now();
  late DateTime _month = DateTime(_selected.year, _selected.month);
  bool _byList = false;

  /// Null là tất cả.
  EventType? _filter;

  void _select(DateTime date) => setState(() {
    _selected = date;
    _month = DateTime(date.year, date.month);
  });

  void _changeMonth(int offset) =>
      setState(() => _month = DateTime(_month.year, _month.month + offset));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final showLunar = ref
        .watch(settingsViewModelProvider)
        .enabled
        .contains(AppToggle.showLunar);
    bool matches(FamilyEvent event) => _filter == null || event.type == _filter;
    final events = ref.watch(eventsViewModelProvider).where(matches).toList();
    final upcoming = ref.watch(upcomingEventsProvider).where(matches).toList();
    return AppTabPage(
      children: [
        AppTabHeader(
          title: l10n.clanCalendar,
          subtitle: l10n.clanCalendarSubtitle,
          actions: [
            AppIconButton(
              icon: Icons.add,
              label: l10n.createEvent,
              filled: true,
              onPressed: () => context.push(CreateEventView(date: _selected)),
            ),
          ],
        ),
        if (!_byList)
          MonthBar(
            month: _month,
            showLunar: showLunar,
            onChange: _changeMonth,
            onToday: () => _select(DateTime.now()),
          ),
        CupertinoSlidingSegmentedControl<bool>(
          groupValue: _byList,
          thumbColor: context.colorScheme.primaryContainer,
          onValueChanged: (value) => setState(() => _byList = value!),
          children: {
            false: _SegmentLabel(l10n.viewByMonth),
            true: _SegmentLabel(l10n.viewAsList),
          },
        ),
        AppChoices<EventType?>(
          values: const [
            null,
            EventType.anniversary,
            EventType.birthday,
            EventType.gathering,
            EventType.holiday,
          ],
          labelOf: (type) => type?.label(l10n) ?? l10n.all,
          selected: _filter,
          onSelected: (type) => setState(() => _filter = type),
        ),
        if (_byList)
          _EventList(events: events)
        else ...[
          MonthGrid(
            month: _month,
            selected: _selected,
            events: events,
            showLunar: showLunar,
            onSelected: _select,
          ),
          Text(
            l10n.selectedDay(
              '${_selected.day}/${_selected.month} '
              '(${l10n.lunarShort(LunarDate.from(_selected).text)})',
            ),
            style: context.textTheme.labelLarge,
          ),
          _EventList(
            events: [
              for (final event in events)
                if (event.start.isSameDay(_selected)) event,
            ],
          ),
          if (upcoming.isNotEmpty) ...[
            SectionHeader(title: l10n.upcomingEvents),
            _EventList(events: upcoming),
          ],
        ],
      ],
    );
  }
}

class _SegmentLabel extends StatelessWidget {
  const _SegmentLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
    child: Text(
      label,
      textAlign: TextAlign.center,
      style: context.textTheme.labelMedium,
    ),
  );
}

/// Các thẻ sự kiện, hoặc dòng báo không có sự kiện nào.
class _EventList extends StatelessWidget {
  const _EventList({required this.events});

  final List<FamilyEvent> events;

  @override
  Widget build(BuildContext context) => events.isEmpty
      ? AppCard(
          child: Text(
            context.l10n.noEvents,
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall,
          ),
        )
      : Column(
          spacing: AppSpacing.sm,
          children: [for (final event in events) EventCard(event: event)],
        );
}
