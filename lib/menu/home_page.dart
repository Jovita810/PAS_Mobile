import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jovita_pas_mobile/controller/list_makanan_controller.dart';
import 'package:jovita_pas_mobile/pages/transaksi_pembelian_page.dart';

class HomePage extends StatelessWidget {
  final controller = Get.put(ListMakananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.all(10),
        height: 190,
        child: Obx(
            () => ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.listMakanan.length,
            itemBuilder: (context, index){
              final makanan = controller.listMakanan[index];
                return SizedBox( 
                  width: 140,
                  child: Card(
                    child: InkWell(
                    onTap: () {
                      Get.to(
                        () => TransaksiPembelianPage(),
                        arguments: makanan,
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.all(8),
                      child: Column(
                        children: [
                          Image.network(
                            makanan.gambarMakanan,
                            height: 100,
                            width: 120,
                            fit: BoxFit.cover,
                          ),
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
                            style: TextStyle(
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}