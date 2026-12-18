import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';

/// Base contract for asynchronous domain use cases.
abstract class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
