import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tugas2_flutter_11pplg2_08/bloc/bangundatar_bloc.dart';
import 'package:tugas2_flutter_11pplg2_08/components/custom_button.dart';
import 'package:tugas2_flutter_11pplg2_08/components/custom_textfield.dart';
import 'package:tugas2_flutter_11pplg2_08/events/bangundatar_event.dart';
import 'package:tugas2_flutter_11pplg2_08/states/bangundatar_state.dart';

class BangunDatarPage extends StatelessWidget {
  const BangunDatarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController panjangController = TextEditingController();
    final TextEditingController lebarController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.grey[50], 
      appBar: AppBar(
        title: const Text('Hitung Persegi Panjang', 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      
      body: Container(
        padding: const EdgeInsets.all(20), 
        child: Column(
          children: [
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  label: "Panjang",
                  controller: panjangController,
                  icon: Icons.straighten,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: CustomTextField(
                  label: "Lebar",
                  controller: lebarController,
                  icon: Icons.square_foot,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: CustomButton(
                  myText: "LUAS",
                  myTextColor: Colors.white,
                  myBackgroundColor: Colors.blueAccent,
                  icon: Icons.calculate,
                  onPressed: () {
                    double p = double.tryParse(panjangController.text) ?? 0;
                    double l = double.tryParse(lebarController.text) ?? 0;
                    context.read<BangunDatarBloc>().add(HitungLuas(p, l));
                  },
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: CustomButton(
                  myText: "KELILING",
                  myTextColor: Colors.white,
                  myBackgroundColor: Colors.indigo,
                  icon: Icons.architecture,
                  onPressed: () {
                    double p = double.tryParse(panjangController.text) ?? 0;
                    double l = double.tryParse(lebarController.text) ?? 0;
                    context.read<BangunDatarBloc>().add(HitungKeliling(p, l));
                  },
                ),
              ),
            ],
          ),

            const Spacer(), 

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: BlocBuilder<BangunDatarBloc, BangunDatarState>(
                builder: (context, state) {
                  String teksHasil = "HASIL";
                  if (state is BangunDatarInitial) teksHasil = state.hasil;
                  return Column(
                    children: [
                      Text("HASIL PERHITUNGAN", 
                        style: TextStyle(fontSize: 12, color: Colors.grey[600], letterSpacing: 1.2)),
                      const SizedBox(height: 10),
                      Text(
                        teksHasil,
                        style: const TextStyle(
                          fontSize: 28, 
                          fontWeight: FontWeight.w900, 
                          color: Colors.black87
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  panjangController.clear();
                  lebarController.clear();
                  context.read<BangunDatarBloc>().add(ResetData());
                },
                icon: const Icon(Icons.delete_sweep),
                label: const Text("RESET DATA", style: TextStyle(fontWeight: FontWeight.bold)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  side: const BorderSide(width: 2, color: Colors.redAccent),
                  foregroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}