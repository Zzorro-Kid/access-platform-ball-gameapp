import 'package:dartz/dartz.dart';
import '../../errors/failures.dart';
import '../../network/network_info.dart';

abstract class BaseRepository {
  final NetworkInfo networkInfo;

  BaseRepository({required this.networkInfo});

  Future<Either<Failure, T>> checkNetworkAndDoRequest<T>({
    required Future<T> Function() remoteRequest,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteRequest();
        return Right(result);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure());
    }
  }
}
