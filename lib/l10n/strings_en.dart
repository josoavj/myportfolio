import 'package:myportfolio/l10n/strings_fr.dart';

/// Traductions disponibles. Les textes non redéfinis gardent le français
/// tant que la section correspondante n'est pas traduite.
class EnStrings extends FrStrings {
  const EnStrings();

  @override
  String get heroGreeting => 'Hi, I\'m';

  @override
  String get cvButton => 'My CV';

  @override
  String get aboutTitle => 'Who am I?';

  @override
  String get aboutProfile =>
      'I\'m Josoa Vonjiniaina, a developer based in Madagascar, driven by a constant will to learn and to build. '
      'I specialise in the Flutter ecosystem — mobile apps and desktop software — and in backend architecture. I create and shape complete software solutions and applications. '
      '\n \n What matters most when I build? Polished, intuitive interfaces that stay smooth and responsive, with security considered from the very first line of code. '
      'My goal is not to ship something that merely works today, but to build a clean, scalable architecture able to absorb tomorrow\'s growth without losing quality. '
      '\n \n With my Master\'s in Computer Science and Telecommunications nearly complete, I put that craft to work on ambitious projects: designing new solutions from scratch, or improving existing ones to give users the best possible experience. '
      'My work on the APEXNova Labs side project embodies that vision through collaboration and open source.';

  @override
  String get aboutRankDescription =>
      'Among the most active (total contributions)';

  @override
  String get aboutReposLabel => 'Public Projects';

  @override
  String get aboutReposDescription => 'Repositories on GitHub';

  @override
  String get aboutCommitsDescription => 'Commits, PRs & issues';

  @override
  String get githubStatsError => 'Could not load GitHub stats';
}
