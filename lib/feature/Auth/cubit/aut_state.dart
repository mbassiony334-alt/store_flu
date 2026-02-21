part of 'aut_cubit.dart';

@immutable
sealed class AutState {}

final class AutInitial extends AutState {}

final class UpdateIMg extends AutState {}

final class AutLoading extends AutState {}

final class AutLogainState extends AutState {
  final dynamic login;

  AutLogainState({required this.login});
}

final class AutregestState extends AutState {
  final dynamic regest;

  AutregestState({required this.regest});
}
