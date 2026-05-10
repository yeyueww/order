import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'dart:convert';
import 'dart:async';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  runApp(const displayPage());
}

class displayPage extends StatefulWidget {
  const displayPage({super.key});

  @override
  State<displayPage> createState() => _displayPageState();
}

class _displayPageState extends State<displayPage> {
  List<OrderIds> canTakeAwayOrderIds = [];
  List<OrderIds> cantTakeAwayOrderIds = [];
  Timer? _timer;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    parseOrderIds();

    // 每10秒刷新一次数据
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      parseOrderIds();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  parseOrderIds() async {
    setState(() {
      isLoading = true;
    });

    try {
      final responseBody1 = await get(Uri.parse('https://ordering.yeyue.org/orders_cant_take_away_id'));
      final responseBody2 = await get(Uri.parse('https://ordering.yeyue.org/orders_can_take_away_id'));

      final parsed1 = jsonDecode(responseBody1.body).cast<Map<String, dynamic>>();
      final parsed2 = jsonDecode(responseBody2.body).cast<Map<String, dynamic>>();

      setState(() {
        cantTakeAwayOrderIds = parsed1.map<OrderIds>((json) => OrderIds.fromJson(json)).toList();
        canTakeAwayOrderIds = parsed2.map<OrderIds>((json) => OrderIds.fromJson(json)).toList();
        isLoading = false;
      });
    } catch (e) {
      print('Error fetching data: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Display!!!',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        body: Row(
            children: [
              // 左侧 - 不可拿走的订单
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    border: const Border(right: BorderSide(color: Colors.black26))
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        color: Colors.red.shade200,
                        width: double.infinity,
                        child: const Text(
                          '製作中',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        child: cantTakeAwayOrderIds.isEmpty
                          ? const Center(child: Text('歡迎光臨！！！', style: TextStyle(fontSize: 24)))
                          : GridView.builder(
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                childAspectRatio: 2.5,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                              itemCount: cantTakeAwayOrderIds.length,
                              padding: const EdgeInsets.all(8),
                              itemBuilder: (context, index) {
                                return Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.red.shade300, width: 2),
                                    borderRadius: BorderRadius.circular(8),
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.red.shade100,
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Text(
                                      cantTakeAwayOrderIds[index].id_common == 0 ? cantTakeAwayOrderIds[index].id.toString() : cantTakeAwayOrderIds[index].id_common.toString(),
                                      style: const TextStyle(fontSize: 50),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                );
                              },
                            ),
                      ),
                    ],
                  ),
                ),
              ),

              // 右侧 - 可拿走的订单
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        color: Colors.green.shade200,
                        width: double.infinity,
                        child: const Text(
                          '可取餐',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        child: canTakeAwayOrderIds.isEmpty
                          ? const Center(child: Text('沒有可拿的訂單', style: TextStyle(fontSize: 24)))
                          : GridView.builder(
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                childAspectRatio: 2.5,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                              itemCount: canTakeAwayOrderIds.length,
                              padding: const EdgeInsets.all(8),
                              itemBuilder: (context, index) {
                                return Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.green.shade400, width: 2),
                                    borderRadius: BorderRadius.circular(8),
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.green.shade100,
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Text(
                                      canTakeAwayOrderIds[index].id_common == 0 ? canTakeAwayOrderIds[index].id.toString() : canTakeAwayOrderIds[index].id_common.toString(),
                                      style: const TextStyle(fontSize: 50),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                );
                              },
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
      )
    );
  }
}

class OrderIds {
  final int id;
  final int id_common;

  OrderIds({required this.id,required this.id_common});

  factory OrderIds.fromJson(Map<String, dynamic> json) {
    return OrderIds(
      id: json['id'],
      id_common: json['id_common'],
    );
  }
}
