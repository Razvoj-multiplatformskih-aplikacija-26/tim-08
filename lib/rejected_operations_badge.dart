import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

class RejectedOperationsBadge extends StatelessWidget {
  const RejectedOperationsBadge({
    super.key,
    required this.store,
    required this.korisnikId,
  });

  final OfflineDogadjajRepository store;
  final KorisnikId korisnikId;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<OdbijenaOperacija>>(
      stream: store.pratiOdbijeneOperacije(korisnikId),
      builder: (context, snapshot) {
        final sve = snapshot.data ?? const [];
        final neprocitane = sve.where((o) => !o.potvrdjeno).toList();

        return IconButton(
          icon: Badge(
            isLabelVisible: neprocitane.isNotEmpty,
            label: Text('${neprocitane.length}'),
            child: const Icon(Icons.notifications_outlined),
          ),
          onPressed: () {
            showModalBottomSheet<void>(
              context: context,
              builder: (_) => _RejectedOperationsSheet(
                store: store,
                operacije: sve,
              ),
            );
          },
        );
      },
    );
  }
}

class _RejectedOperationsSheet extends StatelessWidget {
  const _RejectedOperationsSheet({
    required this.store,
    required this.operacije,
  });

  final OfflineDogadjajRepository store;
  final List<OdbijenaOperacija> operacije;

  @override
  Widget build(BuildContext context) {
    if (operacije.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Text('Nema odbijenih operacija.'),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: operacije.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final op = operacije[index];
        return ListTile(
          title: Text('${op.tipOperacije} (${op.kodGreske})'),
          subtitle: Text('${op.razlog}\n${op.odbijeno.toLocal()}'),
          isThreeLine: true,
          trailing: op.potvrdjeno
              ? const Icon(Icons.check, color: Colors.grey)
              : TextButton(
                  onPressed: () => store.potvrdiOdbijenuOperaciju(op.id),
                  child: const Text('U redu'),
                ),
        );
      },
    );
  }
}