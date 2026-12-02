import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jovita_pas_mobile/components/custom_button.dart';
import 'package:jovita_pas_mobile/components/custom_textfield.dart';
import 'package:jovita_pas_mobile/models/makanan_model.dart';
import 'package:jovita_pas_mobile/controller/transaksi_pembelian_controller.dart';

class TransaksiPembelianPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    TextEditingController jumlahMakanan = TextEditingController();

    final makanan = Get.arguments as MakananModel;
    
    final controller = Get.put(
      TransaksiPembelianController(makanan: makanan),
    );
    
    return Scaffold(
      appBar: AppBar(
        title: Text("Transaksi Pembelian Makanan"),
      ),

    body: SingleChildScrollView(
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
          children: [

            Text(
              makanan.namaMakanan,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 15),

            Image.network(
              makanan.gambarMakanan,
              width: 300,
              height: 200,
              fit: BoxFit.cover,
            ),
            
            SizedBox(height: 7),

            Text(
              makanan.deskripsiMakanan
            ),

            SizedBox(height: 12),

            Text(
              "Harga: Rp${makanan.hargaMakanan}",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
              ),
            ),

            SizedBox(height: 3),

            Obx(
                () => Text(
                  "Subtotal: Rp${controller.hasilSubtotal.value}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
            ),

            SizedBox(height: 3),
            
            Obx(
              () => Text(
                "PPN: Rp${controller.hasilPPN.value}",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 3),

            Obx(
              () => Text(
                "Total: Rp${controller.hasilTotal.value}",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 15),

            CustomTextfield(txtController: jumlahMakanan, myHint: "Input jumlah makanan"),
            
            SizedBox(height: 10),

            CustomButton(
              myButtonText: "Bayar",
              onTap: () {
                final jumlah = int.tryParse(jumlahMakanan.text);

                  if (jumlah == null || jumlah <= 0) {
                    Get.snackbar(
                      "Error",
                      "Masukkan jumlah makanan yang valid",
                    );
                    return;
                  }

                  controller.hitung(jumlah);
              },
            ),
        ],
      )
    ),
    ),
    ),
    );
  }
}