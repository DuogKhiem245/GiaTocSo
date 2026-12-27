// Screen 20 – Tạo sự kiện. Mở kèm [event] để sửa sự kiện có sẵn.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/form_utils.dart';
import 'package:gia_toc_so/core/utils/validators.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/settings/viewmodels/profile_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_picker_field.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';

import '../models/family_event.dart';
import '../viewmodels/events_view_model.dart';
import 'widgets/event_labels.dart';
import 'widgets/event_time_card.dart';
import 'widgets/remind_days_field.dart';

class CreateEventView extends ConsumerStatefulWidget {
  const CreateEventView({super.key, this.event, this.date});

  /// Sự kiện cần sửa, null là tạo mới.
  final FamilyEvent? event;

  /// Ngày chọn sẵn khi tạo mới.
  final DateTime? date;

  @override
  ConsumerState<CreateEventView> createState() => _CreateEventViewState();
}

class _CreateEventViewState extends ConsumerState<CreateEventView> {
  final _formKey = GlobalKey<FormState>();
  late final _event = widget.event;
  late final _title = TextEditingController(text: _event?.title);
  late final _member = TextEditingController(text: _event?.honoree?.name);
  late final _place = TextEditingController(text: _event?.place);
  late final _note = TextEditingController(text: _event?.note);

  late EventType _type = _event?.type ?? EventType.anniversary;
  late DateTime _start = _event?.start ?? _defaultStart();
  late bool _allDay = _event?.allDay ?? false;
  late EventRepeat _repeat = _event?.repeat ?? EventRepeat.lunarYearly;
  late bool _moveShortMonth = _event?.moveShortMonth ?? true;
  late int _remindDays = _event?.remindDays ?? 3;
  late EventAudience _audience = _event?.audience ?? EventAudience.wholeClan;

  /// 08:30 của ngày chọn sẵn.
  DateTime _defaultStart() {
    final date = widget.date ?? DateTime.now();
    return DateTime(date.year, date.month, date.day, 8, 30);
  }

  @override
  void dispose() {
    for (final controller in [_title, _member, _place, _note]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (!validateForm(_formKey)) return;
    final member = _member.text.trim();
    // Giữ lại giờ kết thúc nếu giờ bắt đầu không bị đổi.
    final end = _start == _event?.start ? _event?.end : null;
    ref
        .read(eventsViewModelProvider.notifier)
        .save(
          FamilyEvent(
            id: _event?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
            type: _type,
            title: _title.text.trim(),
            start: _start,
            end: end,
            allDay: _allDay,
            place: _place.text.trim(),
            note: _note.text.trim(),
            image: _event?.image,
            honoree: member.isEmpty
                ? null
                : member == _event?.honoree?.name
                ? _event?.honoree
                : (name: member, avatar: null),
            organizer: _event == null
                ? (
                    name: ref.read(profileViewModelProvider).name,
                    avatar: ref.read(profileViewModelProvider).avatar,
                  )
                : _event.organizer,
            repeat: _repeat,
            moveShortMonth: _moveShortMonth,
            remindDays: _remindDays,
            reminderOn: _event?.reminderOn ?? true,
            audience: _audience,
            attendance: _event?.attendance,
          ),
        );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final (:clans, :activeId) = ref.watch(clansViewModelProvider);
    final members =
        clans.where((clan) => clan.id == activeId).firstOrNull?.memberCount ??
        1;
    return AppPage(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            AppBackHeader(
              title: _event == null ? l10n.createEvent : l10n.editEvent,
            ),
            _FormCard(
              children: [
                AppTextField(
                  label: l10n.eventName,
                  placeholder: l10n.eventNameHint,
                  controller: _title,
                  textCapitalization: TextCapitalization.sentences,
                  validator: (value) => Validators.required(l10n, value),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.sm,
                  children: [
                    Text(l10n.eventType, style: text.labelMedium),
                    AppChoices(
                      values: EventType.values,
                      labelOf: (type) => type.label(l10n),
                      selected: _type,
                      layout: ChoiceLayout.wrap,
                      onSelected: (type) => setState(() => _type = type),
                    ),
                  ],
                ),
                AppTextField(
                  label: l10n.relatedMember,
                  placeholder: l10n.relatedMemberHint,
                  controller: _member,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.done,
                ),
              ],
            ),
            EventTimeCard(
              start: _start,
              allDay: _allDay,
              repeat: _repeat,
              moveShortMonth: _moveShortMonth,
              onStart: (value) => setState(() => _start = value),
              onAllDay: (value) => setState(() => _allDay = value),
              onRepeat: (value) => setState(() => _repeat = value),
              onMoveShortMonth: (value) =>
                  setState(() => _moveShortMonth = value),
            ),
            _FormCard(
              children: [
                RemindDaysField(
                  days: _remindDays,
                  onChanged: (value) => setState(() => _remindDays = value),
                ),
                AppTextField(
                  label: l10n.place,
                  placeholder: l10n.placeHint,
                  controller: _place,
                  textCapitalization: TextCapitalization.sentences,
                ),
                AppTextField(
                  label: l10n.note,
                  placeholder: l10n.eventNoteHint,
                  controller: _note,
                  textCapitalization: TextCapitalization.sentences,
                  maxLines: 3,
                ),
                AppSelectField(
                  label: l10n.audience,
                  value: _audience,
                  options: EventAudience.values,
                  labelOf: (value) => value.label(l10n, members),
                  onChanged: (value) => setState(() => _audience = value),
                ),
              ],
            ),
            AppButton(label: l10n.saveEvent, onPressed: _save),
            AppGap.vSm,
          ],
        ),
      ),
    );
  }
}

class _FormCard extends StatelessWidget {
  const _FormCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: children,
    ),
  );
}
