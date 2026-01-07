abstract class BangunDatarEvent {}

class HitungLuas extends BangunDatarEvent {
  final double panjang;
  final double lebar;
  HitungLuas(this.panjang, this.lebar);
}

class HitungKeliling extends BangunDatarEvent {
  final double panjang;
  final double lebar;
  HitungKeliling(this.panjang, this.lebar);
}

class ResetData extends BangunDatarEvent {}