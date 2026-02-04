import 'package:domain/src/value_objects/paginator.dart';
import 'package:test/test.dart';

typedef _TotalPagesCase = ({
  String testName,
  Paginator paginator,
  int expectedTotalPages,
});

typedef _HasNextPageCase = ({
  String testName,
  Paginator paginator,
  bool expectedHasNextPage,
});

typedef _HasPreviousPageCase = ({
  String testName,
  Paginator paginator,
  bool expectedHasPreviousPage,
});

typedef _NextCase = ({
  String testName,
  Paginator paginator,
  Paginator expectedNext,
});

typedef _PreviousCase = ({
  String testName,
  Paginator paginator,
  Paginator expectedPrevious,
});

void main() {
  group('Paginator', () {
    group('constructor', () {
      test('should create paginator with given properties', () {
        // arrange & act
        const paginator = Paginator(
          page: 1,
          limit: 10,
          totalItems: 100,
        );

        // assert
        expect(paginator.page, equals(1));
        expect(paginator.limit, equals(10));
        expect(paginator.totalItems, equals(100));
      });
    });

    group('totalPages', () {
      final cases = <_TotalPagesCase>[
        (
          testName: 'should return 1 when totalItems is 0',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 0),
          expectedTotalPages: 1,
        ),
        (
          testName:
              'should calculate totalPages correctly when evenly divisible',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 100),
          expectedTotalPages: 10,
        ),
        (
          testName: 'should round up totalPages when not evenly divisible',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 95),
          expectedTotalPages: 10,
        ),
        (
          testName: 'should calculate totalPages for partial last page',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 91),
          expectedTotalPages: 10,
        ),
        (
          testName: 'should return 1 for single item',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 1),
          expectedTotalPages: 1,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :paginator, :expectedTotalPages) = tc;
        test(testName, () {
          // act
          final totalPages = paginator.totalPages;

          // assert
          expect(totalPages, equals(expectedTotalPages));
        });
      }
    });

    group('hasNextPage', () {
      final cases = <_HasNextPageCase>[
        (
          testName: 'should return true when on first page of many',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 100),
          expectedHasNextPage: true,
        ),
        (
          testName: 'should return true when on middle page',
          paginator: const Paginator(page: 5, limit: 10, totalItems: 100),
          expectedHasNextPage: true,
        ),
        (
          testName: 'should return false when on last page',
          paginator: const Paginator(page: 10, limit: 10, totalItems: 100),
          expectedHasNextPage: false,
        ),
        (
          testName: 'should return false when only one page',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 5),
          expectedHasNextPage: false,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :paginator, :expectedHasNextPage) = tc;
        test(testName, () {
          // act
          final hasNextPage = paginator.hasNextPage;

          // assert
          expect(hasNextPage, equals(expectedHasNextPage));
        });
      }
    });

    group('hasPreviousPage', () {
      final cases = <_HasPreviousPageCase>[
        (
          testName: 'should return false when on first page',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 100),
          expectedHasPreviousPage: false,
        ),
        (
          testName: 'should return true when on second page',
          paginator: const Paginator(page: 2, limit: 10, totalItems: 100),
          expectedHasPreviousPage: true,
        ),
        (
          testName: 'should return true when on middle page',
          paginator: const Paginator(page: 5, limit: 10, totalItems: 100),
          expectedHasPreviousPage: true,
        ),
        (
          testName: 'should return true when on last page',
          paginator: const Paginator(page: 10, limit: 10, totalItems: 100),
          expectedHasPreviousPage: true,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :paginator, :expectedHasPreviousPage) = tc;
        test(testName, () {
          // act
          final hasPreviousPage = paginator.hasPreviousPage;

          // assert
          expect(hasPreviousPage, equals(expectedHasPreviousPage));
        });
      }
    });

    group('next', () {
      final cases = <_NextCase>[
        (
          testName: 'should return next page when hasNextPage is true',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 100),
          expectedNext: const Paginator(page: 2, limit: 10, totalItems: 100),
        ),
        (
          testName: 'should return same page when on last page',
          paginator: const Paginator(page: 10, limit: 10, totalItems: 100),
          expectedNext: const Paginator(page: 10, limit: 10, totalItems: 100),
        ),
        (
          testName: 'should return same page when only one page exists',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 5),
          expectedNext: const Paginator(page: 1, limit: 10, totalItems: 5),
        ),
      ];

      for (final tc in cases) {
        final (:testName, :paginator, :expectedNext) = tc;
        test(testName, () {
          // act
          final next = paginator.next;

          // assert
          expect(next.page, equals(expectedNext.page));
          expect(next.limit, equals(expectedNext.limit));
          expect(next.totalItems, equals(expectedNext.totalItems));
        });
      }
    });

    group('previous', () {
      final cases = <_PreviousCase>[
        (
          testName: 'should return previous page when hasPreviousPage is true',
          paginator: const Paginator(page: 5, limit: 10, totalItems: 100),
          expectedPrevious: const Paginator(
            page: 4,
            limit: 10,
            totalItems: 100,
          ),
        ),
        (
          testName: 'should return same page when on first page',
          paginator: const Paginator(page: 1, limit: 10, totalItems: 100),
          expectedPrevious: const Paginator(
            page: 1,
            limit: 10,
            totalItems: 100,
          ),
        ),
        (
          testName: 'should return previous from second page',
          paginator: const Paginator(page: 2, limit: 10, totalItems: 100),
          expectedPrevious: const Paginator(
            page: 1,
            limit: 10,
            totalItems: 100,
          ),
        ),
      ];

      for (final tc in cases) {
        final (:testName, :paginator, :expectedPrevious) = tc;
        test(testName, () {
          // act
          final previous = paginator.previous;

          // assert
          expect(previous.page, equals(expectedPrevious.page));
          expect(previous.limit, equals(expectedPrevious.limit));
          expect(previous.totalItems, equals(expectedPrevious.totalItems));
        });
      }
    });

    group('JSON serialization', () {
      test('should serialize to JSON correctly', () {
        // arrange
        const paginator = Paginator(
          page: 2,
          limit: 20,
          totalItems: 150,
        );

        // act
        final json = paginator.toJson();

        // assert
        expect(json, {
          'page': 2,
          'limit': 20,
          'totalItems': 150,
        });
      });

      test('should deserialize from JSON correctly', () {
        // arrange
        final json = {
          'page': 3,
          'limit': 15,
          'totalItems': 200,
        };

        // act
        final paginator = Paginator.fromJson(json);

        // assert
        expect(paginator.page, 3);
        expect(paginator.limit, 15);
        expect(paginator.totalItems, 200);
      });

      test('should maintain equality after JSON round-trip', () {
        // arrange
        const original = Paginator(
          page: 5,
          limit: 10,
          totalItems: 100,
        );

        // act
        final json = original.toJson();
        final deserialized = Paginator.fromJson(json);

        // assert
        expect(deserialized, equals(original));
      });
    });
  });
}
