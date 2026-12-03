import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jovita_pas_mobile/controller/list_makanan_controller.dart';
import 'package:jovita_pas_mobile/pages/transaksi_pembelian_page.dart';

class HomePage extends StatelessWidget {
  final controller = Get.put(ListMakananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => ListView.builder(
          padding: EdgeInsets.all(10),
          itemCount: controller.listMakanan.length,
          itemBuilder: (context, index) {
            final makanan = controller.listMakanan[index];
            return Card(
              margin: EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () {
                  Get.to(() => TransaksiPembelianPage(), arguments: makanan);
                },
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: Row(
                    children: [
                      Image.network(
                        makanan.gambarMakanan,
                        height: 100,
                        width: 120,
                        fit: BoxFit.cover,
                      ),

                      SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              makanan.namaMakanan,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Rp${makanan.hargaMakanan}",
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
