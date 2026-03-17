import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
abstract class Failure with _$Failure {
  const factory Failure.serverError({String? message}) = ServerFailure;
  const factory Failure.databaseError({String? message}) = DatabaseFailure;
  const factory Failure.unexpectedError({String? message}) = UnexpectedFailure;
}
