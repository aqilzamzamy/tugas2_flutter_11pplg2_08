import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tugas2_flutter_11pplg2_08/events/bangundatar_event.dart';
import 'package:tugas2_flutter_11pplg2_08/states/bangundatar_state.dart';

class BangunDatarBloc extends Bloc<BangunDatarEvent, BangunDatarState> {
  BangunDatarBloc() : super(BangunDatarInitial()) {
    
    on<HitungLuas>((event, emit) {
      double hasil = event.panjang * event.lebar;
      emit(BangunDatarInitial(hasil: "Luas: $hasil"));
    });

    on<HitungKeliling>((event, emit) {
      double hasil = 2 * (event.panjang + event.lebar);
      emit(BangunDatarInitial(hasil: "Keliling: $hasil"));
    });

    on<ResetData>((event, emit) {
      emit(BangunDatarInitial(hasil: "HASIL"));
    });
  }
}