import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PaymentPage(),
    );
  }
}

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menu = [
      {
        "title": "PDAM",
        "icon": Icons.water_drop,
        "color": Colors.lightBlue
      },
      {
        "title": "PLN",
        "icon": Icons.lightbulb,
        "color": Colors.amber
      },
      {
        "title": "Gas",
        "icon": Icons.local_fire_department,
        "color": Colors.deepOrange
      },
      {
        "title": "Belanja",
        "icon": Icons.shopping_bag,
        "color": Colors.pink
      },
      {
        "title": "Pulsa",
        "icon": Icons.phone_android,
        "color": Colors.indigo
      },
      {
        "title": "E-Wallet",
        "icon": Icons.credit_card,
        "color": Colors.green
      },
      {
        "title": "Asuransi",
        "icon": Icons.shield,
        "color": Colors.teal
      },
      {
        "title": "Cicilan",
        "icon": Icons.home,
        "color": Colors.deepPurple
      },
      {
        "title": "Tagihan",
        "icon": Icons.receipt_long,
        "color": Colors.blueGrey
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      body: SafeArea(
        child: Center(
          child: Container(
            width: 360,
            margin: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(35),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 15,
                  offset: Offset(0, 5),
                )
              ],
            ),

            child: Column(
              children: [

                // HEADER
                Container(
                  padding: const EdgeInsets.all(20),
                  height: 240,

                  decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 61, 32, 71),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(35),
                      topRight: Radius.circular(35),
                    ),
                  ),

                  child: Column(
                    children: [

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,

                        children: const [

                          Icon(
                            Icons.menu,
                            color: Colors.white,
                            size: 28,
                          ),

                          Text(
                            "PAYMENT",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Icon(
                            Icons.settings,
                            color: Colors.white,
                            size: 28,
                          ),
                        ],
                      ),

                      const SizedBox(height: 35),

                      Row(
                        children: [

                          const CircleAvatar(
                            radius: 40,
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.person,
                              size: 50,
                              color: Colors.blue,
                            ),
                          ),

                          const SizedBox(width: 15),

                          Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: const [

                              Text(
                                "BALANCE",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),

                              SizedBox(height: 8),

                              Text(
                                "Rp 4.180.200",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text(
                                "Mahasiswa TI by Nazwarul",
                                style: TextStyle(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                // MENU
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),

                    physics:
                        const NeverScrollableScrollPhysics(),

                    itemCount: menu.length,

                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 0.85,
                    ),

                    itemBuilder: (context, index) {

                      return Column(
                        children: [

                          CircleAvatar(
                            radius: 32,
                            backgroundColor:
                                menu[index]["color"],

                            child: Icon(
                              menu[index]["icon"],
                              color: Colors.white,
                              size: 30,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            menu[index]["title"],
                            textAlign: TextAlign.center,

                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                // TRANSAKSI
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),

                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius:
                        BorderRadius.circular(15),
                  ),

                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: const [

                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Transaksi Terakhir",
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "Pembayaran PLN",
                          ),
                        ],
                      ),

                      Text(
                        "Rp 250.000",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                const Padding(
                  padding: EdgeInsets.only(
                    right: 25,
                    bottom: 15,
                  ),

                  child: Align(
                    alignment: Alignment.centerRight,

                    child: Text(
                      "more >>",
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}