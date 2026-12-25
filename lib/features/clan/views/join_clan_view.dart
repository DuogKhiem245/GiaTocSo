// Screen 09 – Tham gia gia tộc.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';

import '../viewmodels/join_clan_view_model.dart';
import 'widgets/invite_code_card.dart';
import 'widgets/join_request_card.dart';
import 'widgets/request_pending_card.dart';

class JoinClanView extends ConsumerStatefulWidget {
  const JoinClanView({super.key});

  @override
  ConsumerState<JoinClanView> createState() => _JoinClanViewState();
}

class _JoinClanViewState extends ConsumerState<JoinClanView> {
  final _code = TextEditingController();
  final _message = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    _message.dispose();
    super.dispose();
  }

  void _search() {
    FocusManager.instance.primaryFocus?.unfocus();
    ref.read(joinClanViewModelProvider.notifier).search(_code.text);
  }

  void _send() {
    FocusManager.instance.primaryFocus?.unfocus();
    ref.read(joinClanViewModelProvider.notifier).sendRequest(_message.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (:status, :clan) = ref.watch(joinClanViewModelProvider);
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(title: l10n.joinClanTitle),
          InviteCodeCard(
            code: _code,
            notFound: status == JoinClanStatus.notFound,
            onSearch: _search,
          ),
          if (clan != null) ...[
            Text(l10n.searchResult, style: context.textTheme.titleMedium),
            JoinRequestCard(
              clan: clan,
              message: _message,
              requested: status == JoinClanStatus.requested,
              onSend: _send,
            ),
          ],
          if (status == JoinClanStatus.requested)
            RequestPendingCard(clanName: clan!.name),
          AppGap.vSm,
        ],
      ),
    );
  }
}
