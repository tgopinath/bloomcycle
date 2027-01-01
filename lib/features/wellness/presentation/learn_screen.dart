import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';
import '../data/articles.dart';
import '../../../core/localization/words.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    final tints = [c.lavender, c.mint, c.peach, c.sky, c.sage, c.ringTrack];
    return Scaffold(
      appBar: AppBar(title: Text(l.learnTitle)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(l.reviewPending, style: context.tt.bodyMedium),
        const SizedBox(height: 12),
        for (var i = 0; i < articles.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: BloomCard(
              color: tints[i % tints.length],
              onTap: () => context.push('/learn/${articles[i].id}'),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Row(children: [
                ExcludeSemantics(child: Text(articles[i].emoji, style: const TextStyle(fontSize: 26))),
                const SizedBox(width: 14),
                Expanded(child: Text(Words.of(l.localeName, articles[i].title), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink))),
                Icon(Icons.chevron_right_rounded, color: c.inkSoft),
              ]),
            ),
          ),
      ]),
    );
  }
}

class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key, required this.id});
  final String id;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    String w(String s) => Words.of(L.of(context).localeName, s);
    final a = articles.firstWhere((x) => x.id == id, orElse: () => articles.first);
    return Scaffold(
      appBar: AppBar(),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 0, 20, 40), children: [
        ExcludeSemantics(child: Text(a.emoji, style: const TextStyle(fontSize: 44))),
        const SizedBox(height: 8),
        Semantics(header: true, child: Text(w(a.title), style: context.tt.headlineMedium)),
        const SizedBox(height: 16),
        for (final p in a.body) Padding(padding: const EdgeInsets.only(bottom: 14), child: Text(w(p), style: context.tt.bodyLarge?.copyWith(color: c.ink, height: 1.55))),
        const Divider(height: 32),
        Text('${w('Sources')}: ${a.sources.join(' · ')}', style: context.tt.bodyMedium),
        const SizedBox(height: 4),
        Text(w(reviewStatus), style: context.tt.bodyMedium?.copyWith(fontStyle: FontStyle.italic)),
      ]),
    );
  }
}
