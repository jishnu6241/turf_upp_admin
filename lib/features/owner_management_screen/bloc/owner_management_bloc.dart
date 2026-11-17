import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'owner_management_event.dart';
part 'owner_management_state.dart';

class OwnerManagementBloc
    extends Bloc<OwnerManagementEvent, OwnerManagementState> {
  OwnerManagementBloc() : super(OwnerManagementInitialState()) {
    on<OwnerManagementEvent>((event, emit) async {
      try {
        emit(OwnerManagementLoadingState());
        SupabaseClient supabaseClient = Supabase.instance.client;
        PostgrestFilterBuilder<List<Map<String, dynamic>>> table =
            supabaseClient.from('owners').select('*');
        if (event is GetOwnerManagementEvent) {
          final List<Map<String, dynamic>> owners = await table.order(
            'id',
            ascending: true,
          );

          emit(OwnerManagementGetSuccessState(ownerList: owners));
        } else if (event is BlockOwnerManagementEvent) {
          // Handle BlockOwnerManagementEvent
          // Perform necessary actions and emit appropriate states
          emit(OwnerManagementSuccessState());
        }
      } catch (e) {
        emit(OwnerManagementFailureState());
      }
    });
  }
}
