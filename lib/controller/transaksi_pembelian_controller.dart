import 'package:get/get.dart';
import 'package:jovita_pas_mobile/models/makanan_model.dart';

class TransaksiPembelianController extends GetxController {

  final MakananModel makanan;
  final int hargaMakanan;

    TransaksiPembelianController({required this.makanan})
      : hargaMakanan = int.parse(
          makanan.hargaMakanan.replaceAll('.', ''),
        );

  var hasilSubtotal= 0.obs; 
  var hasilPPN= 0.obs; 
  var hasilTotal= 0.obs; 

  void subtotal(int jumlahMakanan) {
    int subtotalPembelian = hargaMakanan * jumlahMakanan;
    hasilSubtotal.value = subtotalPembelian;
  }

  void ppn(int nilaiSubtotal) {
    double ppnPembelian = nilaiSubtotal * 0.05;
    hasilPPN.value = ppnPembelian.round();
  }

  void total(int nilaiSubtotal, int nilaiPPN) {
    int totalPembayaran = nilaiSubtotal + nilaiPPN;
    hasilTotal.value = totalPembayaran;
  }

    void hitung(int jumlahMakanan) {
    subtotal(jumlahMakanan);
    ppn(hasilSubtotal.value);
    total(hasilSubtotal.value, hasilPPN.value);
  }
}
