import 'package:bandar_motor/shared/models/chat_model.dart';
import 'package:equatable/equatable.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatFailed extends ChatState {}

class ChatLoaded extends ChatState {
  final ChatModelPagination data;

  const ChatLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class ChatListLoaded extends ChatState {
  final List<ChatListModel> data;

  const ChatListLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}
