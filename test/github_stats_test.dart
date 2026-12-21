import 'package:flutter_test/flutter_test.dart';
import 'package:myportfolio/models/github_stats.dart';
import 'package:myportfolio/services/cache_service.dart';

void main() {
  group('GitHub stats models', () {
    test('RepoData uses public fallbacks for missing fields', () {
      final repo = RepoData.fromJson({});

      expect(repo.name, '');
      expect(repo.description, '');
      expect(repo.stars, 0);
      expect(repo.language, 'Unknown');
      expect(repo.url, '');
    });

    test('RepoData parses complete API data', () {
      final repo = RepoData.fromJson({
        'name': 'myportfolio',
        'description': 'Portfolio',
        'stargazers_count': 12,
        'language': 'Dart',
        'html_url': 'https://github.com/josoavj/myportfolio',
      });

      expect(repo.name, 'myportfolio');
      expect(repo.description, 'Portfolio');
      expect(repo.stars, 12);
      expect(repo.language, 'Dart');
      expect(repo.url, 'https://github.com/josoavj/myportfolio');
    });

    test('LanguageData uses an unknown fallback', () {
      expect(LanguageData.fromJson({}).name, 'Unknown');
    });
  });

  group('CacheService', () {
    test('deduplicates concurrent requests for the same key', () async {
      final cache = CacheService();
      cache.clear();
      var computations = 0;

      Future<String> compute() async {
        computations++;
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return 'stats';
      }

      final first = cache.getOrCompute<String>('dedupe', compute);
      final second = cache.getOrCompute<String>('dedupe', compute);

      expect(await first, 'stats');
      expect(await second, 'stats');
      expect(computations, 1);
    });

    test('failed computations are not cached', () async {
      final cache = CacheService();
      cache.clear();
      var computations = 0;

      Future<int> compute() async {
        computations++;
        throw Exception('network error');
      }

      await expectLater(
        cache.getOrCompute<int>('failure', compute),
        throwsException,
      );
      await expectLater(
        cache.getOrCompute<int>('failure', compute),
        throwsException,
      );
      expect(computations, 2);
    });

    test('expired entries are recomputed', () async {
      final cache = CacheService();
      cache.clear();
      var computations = 0;

      Future<int> compute() async => ++computations;

      expect(
        await cache.getOrCompute<int>(
          'ttl',
          compute,
          ttl: const Duration(milliseconds: 1),
        ),
        1,
      );
      await Future<void>.delayed(const Duration(milliseconds: 5));
      expect(
        await cache.getOrCompute<int>(
          'ttl',
          compute,
          ttl: const Duration(milliseconds: 1),
        ),
        2,
      );
    });
  });
}
