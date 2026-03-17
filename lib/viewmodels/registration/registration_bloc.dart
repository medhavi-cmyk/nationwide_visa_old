import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// --- EVENTS ---
abstract class RegistrationEvent extends Equatable {
  const RegistrationEvent();
  @override
  List<Object?> get props => [];
}

class SubmitBasicDetailsEvent extends RegistrationEvent {
  final String name;
  final String email;
  const SubmitBasicDetailsEvent({required this.name, required this.email});
  @override
  List<Object?> get props => [name, email];
}

class SubmitAdditionalInfoEvent extends RegistrationEvent {
  final String visaType;
  final String consultationLanguage;
  const SubmitAdditionalInfoEvent({required this.visaType, required this.consultationLanguage});
  @override
  List<Object?> get props => [visaType, consultationLanguage];
}

// --- STATES ---
abstract class RegistrationState extends Equatable {
  const RegistrationState();
  @override
  List<Object?> get props => [];
}

class RegistrationInitial extends RegistrationState {}
class RegistrationLoading extends RegistrationState {}
class BasicDetailsSaved extends RegistrationState {}
class RegistrationComplete extends RegistrationState {}
class RegistrationError extends RegistrationState {
  final String message;
  const RegistrationError(this.message);
  @override
  List<Object?> get props => [message];
}

// --- BLOC ---
class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  // Temporary locally scoped fields representing the ViewModel state bindings
  String? userName;
  String? userEmail;

  RegistrationBloc() : super(RegistrationInitial()) {
    on<SubmitBasicDetailsEvent>(_onSubmitBasicDetails);
    on<SubmitAdditionalInfoEvent>(_onSubmitAdditionalInfo);
  }

  Future<void> _onSubmitBasicDetails(SubmitBasicDetailsEvent event, Emitter<RegistrationState> emit) async {
    emit(RegistrationLoading());
    try {
      if (event.name.isEmpty || event.email.isEmpty) {
        emit(const RegistrationError("Please fill all required fields."));
        return;
      }
      
      // Store temporarily to use downstream
      userName = event.name;
      userEmail = event.email;
      
      await Future.delayed(const Duration(seconds: 2)); // Mock API delay
      emit(BasicDetailsSaved());
    } catch (e) {
      emit(RegistrationError(e.toString()));
    }
  }

  Future<void> _onSubmitAdditionalInfo(SubmitAdditionalInfoEvent event, Emitter<RegistrationState> emit) async {
    emit(RegistrationLoading());
    try {
      if (event.visaType.isEmpty) {
        emit(const RegistrationError("Please select a valid Visa Type."));
        return;
      }

      await Future.delayed(const Duration(seconds: 2)); // Mock API delay
      emit(RegistrationComplete());
    } catch (e) {
      emit(RegistrationError(e.toString()));
    }
  }
}
