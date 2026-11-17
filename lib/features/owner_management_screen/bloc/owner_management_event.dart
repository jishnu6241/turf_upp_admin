part of 'owner_management_bloc.dart';

@immutable
sealed class OwnerManagementEvent {}

class GetOwnerManagementEvent extends OwnerManagementEvent {
  final String searchQuery;

  GetOwnerManagementEvent({required this.searchQuery});
}

class BlockOwnerManagementEvent extends OwnerManagementEvent {
  final String ownerId;

  BlockOwnerManagementEvent({required this.ownerId});
}
