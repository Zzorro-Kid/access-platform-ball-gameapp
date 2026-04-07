import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/launch_result_model.dart';

abstract class LaunchRepository {
  Future<Either<Failure, LaunchResultModel>> fetchLaunchResult();
}
