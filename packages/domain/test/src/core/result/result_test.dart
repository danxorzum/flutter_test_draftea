import 'package:domain/src/core/result/result.dart';
import 'package:test/test.dart';

typedef _FoldCase = ({
  String testName,
  Result<int, String> result,
  int? expectedSuccess,
  String? expectedError,
});

typedef _PropertyCase = ({
  String testName,
  Result<int, String> result,
  bool expectedIsSuccess,
  bool expectedIsFailure,
});

typedef _ExpectCase = ({
  String testName,
  Result<int, String> result,
  int? expectedValue,
  bool shouldThrow,
});

typedef _ExpectErrorCase = ({
  String testName,
  Result<int, String> result,
  String? expectedError,
  bool shouldThrow,
});

typedef _GetOrElseCase = ({
  String testName,
  Result<int, String> result,
  int Function(String) orElse,
  int expectedValue,
});

typedef _MapCase = ({
  String testName,
  Result<int, String> result,
  String Function(int) mapFn,
  Result<String, String> expectedResult,
});

typedef _MapErrorCase = ({
  String testName,
  Result<int, String> result,
  int Function(String) mapErrorFn,
  Result<int, int> expectedResult,
});

typedef _ToRecordCase = ({
  String testName,
  Result<int, String> result,
  int? expectedValue,
  String? expectedError,
});

void main() {
  group('Result', () {
    group('fold', () {
      final cases = <_FoldCase>[
        (
          testName: 'should execute onSuccess for Success',
          result: const Success<int, String>(42),
          expectedSuccess: 42,
          expectedError: null,
        ),
        (
          testName: 'should execute onError for Failure',
          result: const Failure<int, String>('error'),
          expectedSuccess: null,
          expectedError: 'error',
        ),
      ];

      for (final tc in cases) {
        final (:testName, :result, :expectedSuccess, :expectedError) = tc;
        test(testName, () {
          // act
          final foldResult = result.fold(
            onSuccess: (value) => value,
            onError: (error) => error,
          );

          // assert
          if (expectedSuccess != null) {
            expect(foldResult, equals(expectedSuccess));
          } else {
            expect(foldResult, equals(expectedError));
          }
        });
      }
    });

    group('isSuccess and isFailure', () {
      final cases = <_PropertyCase>[
        (
          testName: 'Success should have isSuccess=true and isFailure=false',
          result: const Success<int, String>(42),
          expectedIsSuccess: true,
          expectedIsFailure: false,
        ),
        (
          testName: 'Failure should have isSuccess=false and isFailure=true',
          result: const Failure<int, String>('error'),
          expectedIsSuccess: false,
          expectedIsFailure: true,
        ),
      ];

      for (final tc in cases) {
        final (
          :testName,
          :result,
          :expectedIsSuccess,
          :expectedIsFailure,
        ) = tc;
        test(testName, () {
          // assert
          expect(result.isSuccess, equals(expectedIsSuccess));
          expect(result.isFailure, equals(expectedIsFailure));
        });
      }
    });

    group('expect', () {
      final cases = <_ExpectCase>[
        (
          testName: 'should return value for Success',
          result: const Success<int, String>(42),
          expectedValue: 42,
          shouldThrow: false,
        ),
        (
          testName: 'should throw StateError for Failure',
          result: const Failure<int, String>('error'),
          expectedValue: null,
          shouldThrow: true,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :result, :expectedValue, :shouldThrow) = tc;
        test(testName, () {
          if (shouldThrow) {
            // assert
            expect(
              result.expect,
              throwsA(isA<StateError>()),
            );
          } else {
            // act
            final value = result.expect();

            // assert
            expect(value, equals(expectedValue));
          }
        });
      }
    });

    group('expectError', () {
      final cases = <_ExpectErrorCase>[
        (
          testName: 'should return error for Failure',
          result: const Failure<int, String>('error'),
          expectedError: 'error',
          shouldThrow: false,
        ),
        (
          testName: 'should throw StateError for Success',
          result: const Success<int, String>(42),
          expectedError: null,
          shouldThrow: true,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :result, :expectedError, :shouldThrow) = tc;
        test(testName, () {
          if (shouldThrow) {
            // assert
            expect(
              result.expectError,
              throwsA(isA<StateError>()),
            );
          } else {
            // act
            final error = result.expectError();

            // assert
            expect(error, equals(expectedError));
          }
        });
      }
    });

    group('getOrElse', () {
      final cases = <_GetOrElseCase>[
        (
          testName: 'should return value for Success',
          result: const Success<int, String>(42),
          orElse: (error) => -1,
          expectedValue: 42,
        ),
        (
          testName: 'should return orElse result for Failure',
          result: const Failure<int, String>('error'),
          orElse: (error) => -1,
          expectedValue: -1,
        ),
      ];

      for (final tc in cases) {
        final (:testName, :result, :orElse, :expectedValue) = tc;
        test(testName, () {
          // act
          final value = result.getOrElse(orElse);

          // assert
          expect(value, equals(expectedValue));
        });
      }
    });

    group('when', () {
      test('should execute onSuccess for Success', () {
        // arrange
        const result = Success<int, String>(42);
        int? capturedValue;

        // act
        result.when(
          onSuccess: (value) => capturedValue = value,
          onError: (error) => capturedValue = null,
        );

        // assert
        expect(capturedValue, equals(42));
      });

      test('should execute onError for Failure', () {
        // arrange
        const result = Failure<int, String>('error');
        String? capturedError;

        // act
        result.when(
          onSuccess: (value) => capturedError = null,
          onError: (error) => capturedError = error,
        );

        // assert
        expect(capturedError, equals('error'));
      });
    });

    group('map', () {
      final cases = <_MapCase>[
        (
          testName: 'should transform success value',
          result: const Success<int, String>(42),
          mapFn: (value) => 'Number: $value',
          expectedResult: const Success<String, String>('Number: 42'),
        ),
        (
          testName: 'should propagate error for Failure',
          result: const Failure<int, String>('error'),
          mapFn: (value) => 'Number: $value',
          expectedResult: const Failure<String, String>('error'),
        ),
      ];

      for (final tc in cases) {
        final (:testName, :result, :mapFn, :expectedResult) = tc;
        test(testName, () {
          // act
          result
              .map(mapFn)
              // assert
              .fold(
                onSuccess: (value) {
                  expect(
                    expectedResult,
                    isA<Success<String, String>>(),
                  );
                  expect(
                    value,
                    equals((expectedResult as Success<String, String>).value),
                  );
                },
                onError: (error) {
                  expect(
                    expectedResult,
                    isA<Failure<String, String>>(),
                  );
                  expect(
                    error,
                    equals((expectedResult as Failure<String, String>).value),
                  );
                },
              );
        });
      }
    });

    group('mapError', () {
      final cases = <_MapErrorCase>[
        (
          testName: 'should transform error value',
          result: const Failure<int, String>('error'),
          mapErrorFn: (error) => error.length,
          expectedResult: const Failure<int, int>(5),
        ),
        (
          testName: 'should propagate success value for Success',
          result: const Success<int, String>(42),
          mapErrorFn: (error) => error.length,
          expectedResult: const Success<int, int>(42),
        ),
      ];

      for (final tc in cases) {
        final (:testName, :result, :mapErrorFn, :expectedResult) = tc;
        test(testName, () {
          // act
          result
              .mapError(mapErrorFn)
              // assert
              .fold(
                onSuccess: (value) {
                  expect(
                    expectedResult,
                    isA<Success<int, int>>(),
                  );
                  expect(
                    value,
                    equals((expectedResult as Success<int, int>).value),
                  );
                },
                onError: (error) {
                  expect(
                    expectedResult,
                    isA<Failure<int, int>>(),
                  );
                  expect(
                    error,
                    equals((expectedResult as Failure<int, int>).value),
                  );
                },
              );
        });
      }
    });

    group('toRecord', () {
      final cases = <_ToRecordCase>[
        (
          testName: 'should return (value, null) for Success',
          result: const Success<int, String>(42),
          expectedValue: 42,
          expectedError: null,
        ),
        (
          testName: 'should return (null, error) for Failure',
          result: const Failure<int, String>('error'),
          expectedValue: null,
          expectedError: 'error',
        ),
      ];

      for (final tc in cases) {
        final (:testName, :result, :expectedValue, :expectedError) = tc;
        test(testName, () {
          // act
          final (value, error) = result.toRecord();

          // assert
          expect(value, equals(expectedValue));
          expect(error, equals(expectedError));
        });
      }
    });
  });
}
