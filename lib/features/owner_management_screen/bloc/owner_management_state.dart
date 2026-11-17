part of 'owner_management_bloc.dart';

@immutable
sealed class OwnerManagementState {}

final class OwnerManagementInitialState extends OwnerManagementState {}

final class OwnerManagementLoadingState extends OwnerManagementState {}

final class OwnerManagementGetSuccessState extends OwnerManagementState {
  final List ownerList;

  OwnerManagementGetSuccessState({required this.ownerList});
}

final class OwnerManagementSuccessState extends OwnerManagementState {}

final class OwnerManagementFailureState extends OwnerManagementState {}
