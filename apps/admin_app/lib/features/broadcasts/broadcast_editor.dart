import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import 'broadcasts_screen.dart';

/// Writes a notification to customers: what it is about, whom it goes to, and
/// its words. Begins about whatever it was opened for.
class BroadcastEditor extends ConsumerStatefulWidget {
  const BroadcastEditor({
    this.customerId,
    this.offerId,
    this.productId,
    this.serviceId,
    super.key,
  });

  final String? customerId;
  final String? offerId;
  final String? productId;
  final String? serviceId;

  @override
  ConsumerState<BroadcastEditor> createState() => _BroadcastEditorState();
}

/// Something a notification can open, with words to begin from.
typedef _Subject = ({
  String id,
  String name,
  String? note,
  String title,
  String body,
});

class _BroadcastEditorState extends ConsumerState<BroadcastEditor> {
  /// As the server takes them.
  static const _longestTitle = 80;
  static const _mostPeople = 20;

  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _body = TextEditingController();
  final _requestId = RequestId();

  late BroadcastKind _kind = widget.offerId != null
      ? BroadcastKind.offer
      : widget.productId != null
      ? BroadcastKind.product
      : widget.serviceId != null
      ? BroadcastKind.service
      : BroadcastKind.greeting;
  late String? _entityId =
      widget.offerId ?? widget.productId ?? widget.serviceId;

  late AudienceGroup _to = widget.customerId == null
      ? AudienceGroup.all
      : AudienceGroup.people;
  String? _makeId;
  LevelId _level = LevelId.gold;
  int _days = 90;
  late Set<String> _people = {?widget.customerId};

  /// What the page itself wrote, to be replaced by its next suggestion. Words
  /// typed by hand stay.
  var _suggested = (title: '', body: '');

  bool _isShown = false;

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  /// Null until the choice is complete.
  Audience? get _audience => switch (_to) {
    AudienceGroup.make =>
      _makeId == null ? null : Audience(to: _to, makeId: _makeId),
    AudienceGroup.level => Audience(to: _to, level: _level),
    AudienceGroup.away => Audience(to: _to, days: _days),
    AudienceGroup.people =>
      _people.isEmpty ? null : Audience(to: _to, ids: _people.toList()..sort()),
    _ => Audience(to: _to),
  };

  void _suggest(String title, String body) {
    final next = (
      title: title.length > _longestTitle
          ? title.substring(0, _longestTitle)
          : title,
      body: body,
    );
    if (_title.text.isEmpty || _title.text == _suggested.title) {
      _title.text = next.title;
    }
    if (_body.text.isEmpty || _body.text == _suggested.body) {
      _body.text = next.body;
    }
    _suggested = next;
  }

  AsyncValue<List<_Subject>> _subjects(AdminL10n l10n) => switch (_kind) {
    BroadcastKind.greeting => const AsyncData([]),
    BroadcastKind.offer => ref.watch(panelOffersProvider).whenData((offers) {
      final now = DateTime.now();
      return [
        for (final offer in offers)
          (
            id: offer.id,
            name: context.pick(offer.titleAr, offer.titleEn),
            // The server refuses these.
            note:
                offer.isActive &&
                    !offer.startsAt.isAfter(now) &&
                    (offer.endsAt?.isAfter(now) ?? true)
                ? null
                : l10n.offerNotShowing,
            title: l10n.newOfferTitle,
            body: context.pick(offer.titleAr, offer.titleEn),
          ),
      ];
    }),
    BroadcastKind.product =>
      ref
          .watch(inventoryProvider)
          .whenData(
            (items) => [
              for (final InventoryItem(:product) in items)
                if (product.isActive)
                  (
                    id: product.id,
                    name: context.pick(product.nameAr, product.nameEn),
                    note: null,
                    title: context.pick(product.nameAr, product.nameEn),
                    body: l10n.productPitch(context.money(product.price)),
                  ),
            ],
          ),
    BroadcastKind.service =>
      ref
          .watch(panelServicesProvider)
          .whenData(
            (services) => [
              for (final service in services)
                if (service.isActive)
                  (
                    id: service.id,
                    name: context.pick(service.nameAr, service.nameEn),
                    note: null,
                    title: context.pick(service.nameAr, service.nameEn),
                    body: l10n.servicePitch(context.money(service.price)),
                  ),
            ],
          ),
  };

  Future<void> _send() async {
    if (!_form.currentState!.validate()) return;
    final audience = _audience;
    if (audience == null) return;
    final l10n = AdminL10n.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final title = _title.text.trim();
    final body = _body.text.trim();
    final repository = ref.read(operationsRepositoryProvider);
    // Counted again: the number on the page may be old by now.
    final preview = await repository.previewBroadcast(_kind, audience);
    if (!mounted ||
        !await confirm(
          context,
          title: title,
          message: '$body\n\n${l10n.previewCount(preview.count)}',
          action: l10n.send,
        )) {
      return;
    }
    final count = await repository.sendBroadcast(
      requestId: _requestId.forContent([
        _kind.name,
        _entityId,
        title,
        body,
        audience,
      ]),
      kind: _kind,
      title: title,
      body: body,
      audience: audience,
      entityId: _entityId,
    );
    ref
      ..invalidate(broadcastsProvider)
      ..invalidate(sentNotificationsProvider);
    messenger.showSnackBar(SnackBar(content: Text(l10n.messageSent(count))));
    if (mounted) context.goInstead(Routes.broadcasts);
  }

  Future<void> _choosePeople() async {
    final chosen = await showDialog<Set<String>>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _PeopleDialog(_people, most: _mostPeople),
    );
    if (chosen == null || !mounted) return;
    setState(() => _people = chosen);
    UnsavedForm.changed(_form.currentContext!);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final audience = _audience;
    final subjects = _subjects(l10n);
    if (_suggested.title.isEmpty) {
      // Opened from the thing itself, once that is known.
      final subject = subjects.value
          ?.where((s) => s.id == _entityId)
          .firstOrNull;
      if (subject != null) {
        void begin() => _suggest(subject.title, subject.body);
        // Fields that already show may not change while the page is built.
        if (_isShown) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _suggested.title.isEmpty) begin();
          });
        } else {
          begin();
        }
      }
    }
    _isShown = true;
    String? twoLetters(String? text) =>
        (text ?? '').trim().length < 2 ? shared.fieldRequired : null;

    return PageFrame(
      title: l10n.sendMessage,
      maxWidth: 640,
      children: [
        UnsavedForm(
          formKey: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.md,
            children: [
              SectionTitle(l10n.kindTitle),
              _Choices(
                values: BroadcastKind.values,
                chosen: _kind,
                label: (kind) => l10n.broadcastKind(kind.name),
                icon: broadcastIcon,
                onChosen: (kind) => setState(() {
                  _kind = kind;
                  _entityId = null;
                  _suggest('', '');
                }),
              ),
              if (_kind == BroadcastKind.greeting)
                Wrap(
                  spacing: Spacing.sm,
                  runSpacing: Spacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(l10n.ideas),
                    for (final (title, body) in [
                      (l10n.ideaFridayTitle, l10n.ideaFridayBody),
                      (l10n.ideaEidTitle, l10n.ideaEidBody),
                      (l10n.ideaThanksTitle, l10n.ideaThanksBody),
                    ])
                      ActionChip(
                        label: Text(title),
                        onPressed: () => setState(() => _suggest(title, body)),
                      ),
                  ],
                )
              else
                AsyncView(
                  value: subjects,
                  onRetry: () => ref
                    ..invalidate(panelOffersProvider)
                    ..invalidate(inventoryProvider)
                    ..invalidate(panelServicesProvider),
                  builder: (subjects) => DropdownButtonFormField<String>(
                    key: ValueKey((_kind, subjects.length)),
                    initialValue: subjects.any((s) => s.id == _entityId)
                        ? _entityId
                        : null,
                    isExpanded: true,
                    menuMaxHeight: 400,
                    decoration: InputDecoration(
                      labelText: switch (_kind) {
                        BroadcastKind.offer => l10n.offer,
                        BroadcastKind.product => l10n.product,
                        _ => l10n.service,
                      },
                    ),
                    items: [
                      for (final subject in subjects)
                        DropdownMenuItem(
                          value: subject.id,
                          enabled: subject.note == null,
                          child: Text(
                            [subject.name, ?subject.note].join(' · '),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    onChanged: (id) => setState(() {
                      _entityId = id;
                      final subject = subjects.firstWhere((s) => s.id == id);
                      _suggest(subject.title, subject.body);
                    }),
                    validator: (id) => id == null ? shared.fieldRequired : null,
                  ),
                ),
              AppTextField(
                controller: _title,
                label: l10n.messageTitle,
                required: true,
                maxLength: _longestTitle,
                validator: twoLetters,
              ),
              AppTextField(
                controller: _body,
                label: l10n.messageBody,
                required: true,
                maxLength: 500,
                maxLines: 4,
                validator: twoLetters,
              ),
              SectionTitle(l10n.audienceTitle),
              _Choices(
                values: AudienceGroup.values,
                chosen: _to,
                label: (group) => l10n.audienceGroup(group.name),
                onChosen: (group) => setState(() => _to = group),
              ),
              ..._details(l10n, shared),
              if (audience != null) _Reach((kind: _kind, audience: audience)),
              Text(
                l10n.messageHelp,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              ActionButton(
                label: l10n.send,
                icon: Icons.send_outlined,
                onPressed: _send,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// What the chosen group still needs to be told.
  List<Widget> _details(AdminL10n l10n, SharedL10n shared) => switch (_to) {
    AudienceGroup.make => [
      AsyncView(
        value: ref.watch(vehicleMakesProvider),
        onRetry: () => ref.invalidate(vehicleMakesProvider),
        builder: (makes) => DropdownButtonFormField<String>(
          initialValue: _makeId,
          isExpanded: true,
          menuMaxHeight: 400,
          decoration: InputDecoration(labelText: shared.make),
          items: [
            for (final make in makes)
              DropdownMenuItem(
                value: make.id,
                child: Text(context.pick(make.nameAr, make.nameEn)),
              ),
          ],
          onChanged: (id) => setState(() => _makeId = id),
          validator: (id) => id == null ? shared.fieldRequired : null,
        ),
      ),
    ],
    AudienceGroup.level => [
      DropdownButtonFormField<LevelId>(
        initialValue: _level,
        isExpanded: true,
        decoration: InputDecoration(labelText: l10n.customerLevel),
        items: [
          for (final level in LevelId.values)
            DropdownMenuItem(
              value: level,
              child: Text(l10n.levelName(level.name)),
            ),
        ],
        onChanged: (level) => setState(() => _level = level!),
      ),
    ],
    AudienceGroup.away => [
      DropdownButtonFormField<int>(
        initialValue: _days,
        isExpanded: true,
        decoration: InputDecoration(labelText: l10n.awayFor),
        items: [
          for (final days in const [30, 60, 90, 180, 365])
            DropdownMenuItem(value: days, child: Text(l10n.daysCount(days))),
        ],
        onChanged: (days) => setState(() => _days = days!),
      ),
    ],
    AudienceGroup.people => [
      if (_people.isNotEmpty)
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            for (final id in _people)
              InputChip(
                label: Text(
                  ref.watch(customerProvider(id)).value?.fullName ?? '…',
                ),
                onDeleted: () =>
                    setState(() => _people = {..._people}..remove(id)),
              ),
          ],
        ),
      FormField<void>(
        validator: (_) => _people.isEmpty ? shared.fieldRequired : null,
        builder: (field) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OutlinedButton.icon(
              onPressed: _choosePeople,
              icon: const Icon(Icons.person_add_alt),
              label: Text(l10n.choosePeople),
            ),
            if (field.errorText case final error? when _people.isEmpty)
              Text(
                error,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
          ],
        ),
      ),
    ],
    AudienceGroup.all || AudienceGroup.newcomers => const [],
  };
}

class _Choices<T> extends StatelessWidget {
  const _Choices({
    required this.values,
    required this.chosen,
    required this.label,
    required this.onChosen,
    this.icon,
  });

  final List<T> values;
  final T chosen;
  final String Function(T value) label;
  final IconData Function(T value)? icon;
  final ValueChanged<T> onChosen;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: Spacing.sm,
    runSpacing: Spacing.sm,
    children: [
      for (final value in values)
        ChoiceChip(
          avatar: icon == null
              ? null
              : Icon(
                  icon!(value),
                  color: value == chosen
                      ? Theme.of(context).colorScheme.onPrimary
                      : null,
                ),
          showCheckmark: icon == null,
          label: Text(label(value)),
          selected: value == chosen,
          onSelected: (_) {
            if (value != chosen) onChosen(value);
          },
        ),
    ],
  );
}

/// How many it would reach, before it is sent.
class _Reach extends ConsumerWidget {
  const _Reach(this.about);

  final ({BroadcastKind kind, Audience audience}) about;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final preview = broadcastPreviewProvider(about);
    return PaddedCard(
      children: [
        AsyncView(
          value: ref.watch(preview),
          onRetry: () => ref.invalidate(preview),
          builder: (reach) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.xs,
            children: [
              Text(
                l10n.previewCount(reach.count),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              if (reach.notAgreed > 0)
                Text(l10n.previewNotAgreed(reach.notAgreed)),
            ],
          ),
        ),
      ],
    );
  }
}

/// Picks customers by name or number. Gives back who was chosen, or null.
class _PeopleDialog extends ConsumerStatefulWidget {
  const _PeopleDialog(this.chosen, {required this.most});

  final Set<String> chosen;
  final int most;

  @override
  ConsumerState<_PeopleDialog> createState() => _PeopleDialogState();
}

class _PeopleDialogState extends ConsumerState<_PeopleDialog> {
  late final _chosen = {...widget.chosen};
  String _text = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final customers = customersProvider(_text);
    return AlertDialog(
      title: Text(l10n.choosePeople),
      scrollable: true,
      content: SizedBox(
        width: 440,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Spacing.sm,
          children: [
            Text(l10n.peopleHelp),
            SearchField(
              label: l10n.searchCustomers,
              onChanged: (text) => setState(() => _text = text),
            ),
            AsyncView(
              value: ref.watch(customers),
              onRetry: () => ref.invalidate(customers),
              builder: (page) {
                // The rest have nowhere to read it.
                final people = [
                  for (final customer in page.items)
                    if (customer.userId != null && !customer.isBlocked)
                      customer,
                ];
                return Column(
                  children: [
                    if (people.isEmpty) Text(l10n.noCustomers),
                    for (final person in people)
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(person.fullName ?? l10n.noName),
                        subtitle: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(
                            localIraqiPhone(person.phone ?? ''),
                            textDirection: TextDirection.ltr,
                          ),
                        ),
                        value: _chosen.contains(person.id),
                        onChanged:
                            _chosen.length >= widget.most &&
                                !_chosen.contains(person.id)
                            ? null
                            : (_) => setState(() {
                                if (!_chosen.remove(person.id)) {
                                  _chosen.add(person.id);
                                }
                              }),
                      ),
                    MoreButton(
                      page: page,
                      onMore: () => ref.read(customers.notifier).loadMore(),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(shared.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _chosen),
          child: Text(shared.save),
        ),
      ],
    );
  }
}
