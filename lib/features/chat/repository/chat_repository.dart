/// Repository for chat
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/features/chat/datasources/chat_local_datasource.dart';
import 'package:foodies/features/chat/datasources/chat_remote_datasource.dart';
import 'package:foodies/features/chat/model/chat_message_model.dart';
import 'package:dartz/dartz.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<ChatMessageModel>>> getMessages();
  Future<Either<Failure, bool>> sendMessage(String message);
}

class ChatRepositoryImpl extends ChatRepository {
  final ChatLocalDataSource localDataSource;
  final ChatRemoteDataSource remoteDataSource;
  
  ChatRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });
  
  @override
  Future<Either<Failure, List<ChatMessageModel>>> getMessages() async {
    try {
      final messages = await remoteDataSource.getMessages();
      return Right(messages);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> sendMessage(String message) async {
    try {
      final success = await remoteDataSource.sendMessage(message);
      return Right(success);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
}
