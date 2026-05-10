import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:http/http.dart';
import 'package:ordering/Services/preferences.dart';
import 'dart:convert';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Order> checkedOrders = [];
  List<Order> uncheckedOrders = [];
  final String AuthId = Preferences().getAuthId();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initializeOrders();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _initializeOrders() async {
    final uncheckedOrdersList = await fetchUncheckedOrders();
    final checkedOrdersList = await fetchCheckedOrders();
    setState(() {
      uncheckedOrders = uncheckedOrdersList;
      checkedOrders = checkedOrdersList;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Center(child: Text('訂單列表')),
          actions: [
            IconButton(
              icon: Icon(Icons.refresh),
              onPressed: () {
                _initializeOrders();
              },
            ),
          ],
          bottom: TabBar(
            controller: _tabController,
            tabs: [
              Tab(text: '已確認訂單'),
              Tab(text: '未確認訂單'),
            ],
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
                child:TabBarView(
                    controller: _tabController,
                    children: [
                      Column(
                        children: [
                          genOrderTotalList(),
                          Expanded(
                            child: genCheckedOrderList(),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Expanded(child:
                            genUncheckedOrderList()
                          ),
                        ],
                      )
                    ]
                )
            )
          ]
        )
    );
  }

  Future<List<Order>> fetchUncheckedOrders() async {
    final response = await get(Uri.parse('https://ordering.yeyue.org/orders_hasnt_checked'));
    final List<Order> _orders = [];
    if (response.statusCode == 200) {
      for (var order in json.decode(response.body)) {
        _orders.add(Order.fromJson(order));
      }
      return _orders;
    } else {
      showDialog(context: context, builder: (BuildContext context) {
        return AlertDialog(
          title: Text('錯誤'),
          content: Column(
            children: [
              Text(response.statusCode.toString()),
              Text(response.body)
            ],
          ),
          actions: [
            TextButton(
              child: Text('確定'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      });
      throw Exception('Failed to load all orders');
    }
  }

  Future<List<Order>> fetchCheckedOrders() async {
    final response = await get(Uri.parse('https://ordering.yeyue.org/orders'));
    final List<Order> _orders = [];
    if (response.statusCode == 200) {
      for (var order in json.decode(response.body)) {
        _orders.add(Order.fromJson(order));
      }
      return _orders;
    } else {
      showDialog(context: context, builder: (BuildContext context) {
        return AlertDialog(
          title: Text('錯誤'),
          content: Column(
            children: [
              Text(response.statusCode.toString()),
              Text(response.body)
            ],
          ),
          actions: [
            TextButton(
              child: Text('確定'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      });
      throw Exception('Failed to load all orders');
    }
  }

  Widget genOrderTotalList() {
    if (checkedOrders.isEmpty) {
      return SizedBox();
    }

    // 计算所有豆花的总数量
    int totalDouHua = checkedOrders.map((order) =>
      order.dh1YYsR +
      order.dh1YYsB +
      order.dh1YRB +
      order.dh1YsRB +
      order.dh2YYsR +
      order.dh2YYsB +
      order.dh2YRB +
      order.dh2YsRB +
      order.dh3YYsR +
      order.dh3YYsB +
      order.dh3YRB +
      order.dh3YsRB
    ).reduce((a, b) => a + b);

    // 先准备所有菜品项和对应数量
    List<OrderItem> orderItems = [
      OrderItem("紅茶", checkedOrders.map((order) => order.blackTea + order.blackTeaYeaGuo).reduce((a, b) => a + b)),
      OrderItem("冬瓜茶", checkedOrders.map((order) => order.dongGuaTea + order.dongGuaTeaYeaGuo).reduce((a, b) => a + b)),
      OrderItem("紅茶冰", checkedOrders.map((order) => order.blackTeaIce).reduce((a, b) => a + b)),
      OrderItem("咖啡冰", checkedOrders.map((order) => order.coffeeIceL + order.coffeeIceS).reduce((a, b) => a + b)),
      OrderItem("檸檬紅茶", checkedOrders.map((order) => order.lemonBlackTea + order.lemonBlackTeaYeaGuo).reduce((a, b) => a + b)),
      OrderItem("豆花", totalDouHua),
      OrderItem("米粉", checkedOrders.map((order) => order.vermicelliL + order.vermicelliS).reduce((a, b) => a + b)),
      OrderItem("粉漿蛋餅", checkedOrders.map((order) => order.eggCake + order.eggCakeC).reduce((a, b) => a + b)),
    ];

    // 筛选出有数量的菜品
    List<OrderItem> validItems = orderItems.where((item) => item.count > 0).toList();

    // 将有效菜品分成每行三个的组
    List<List<OrderItem>> rows = [];
    for (int i = 0; i < validItems.length; i += 3) {
      int end = i + 3;
      if (end > validItems.length) end = validItems.length;
      rows.add(validItems.sublist(i, end));
    }

    return Column(
      children: rows.map((rowItems) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: rowItems.map((item) {
            return Expanded(
              child: Card.outlined(
                margin: EdgeInsets.all(6),
                child: Padding(
                  padding: EdgeInsets.all(6),
                  child: Column(
                    children: [
                      Text(
                        item.name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '${item.count}',
                        style: TextStyle(fontSize: 15, color: Colors.redAccent),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );
      }).toList(),
    );
  }

  Widget genCheckedOrderList() {
    if (checkedOrders.isEmpty) {
      return Center(child: Text("沒有訂單!!!!"));
    }

    return ListView.builder(
      itemCount: checkedOrders.length,
      itemBuilder: (context, index) {
        final order = checkedOrders[index];
        return Card(
          child: Column(
            children: [
              ListTile(
                title: Text('訂單編號: ${order.id}'),
                subtitle: Row(
                  children: [
                    Text('自訂編號: ${order.idCommon}'),
                    SizedBox(width: 20),
                    Text('總金額: ${order.totalAmount}'),
                  ],
                ),
                trailing: IconButton(icon: Icon(Icons.check), onPressed: () async {
                  Response response = await post(Uri.parse('https://ordering.yeyue.org/complete_order'), headers: {"Content-Type": "application/json"}, body: json.encode({"id" :order.id,"auth": AuthId}));
                  if (response.statusCode == 200) {
                    _initializeOrders();
                  } else {
                    showDialog(context: context, builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text('錯誤'),
                        content: Column(
                          children: [
                            Text(response.statusCode.toString()),
                            Text(response.body)
                          ],
                        ),
                        actions: [
                          TextButton(
                            child: Text('確定'),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      );
                    });
                  }
                },),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (order.blackTea != 0)
                      Text("紅茶: ${order.blackTea}"),
                    if (order.blackTeaYeaGuo != 0)
                      Text("紅茶椰果: ${order.blackTeaYeaGuo}"),
                    if (order.blackTeaIce != 0)
                      Text("紅茶冰: ${order.blackTeaIce}"),
                    if (order.dongGuaTea != 0)
                      Text("冬瓜茶: ${order.dongGuaTea}"),
                    if (order.dongGuaTeaYeaGuo != 0)
                      Text("冬瓜茶椰果: ${order.dongGuaTeaYeaGuo}"),
                    if (order.lemonBlackTea != 0)
                      Text("檸檬紅茶: ${order.lemonBlackTea}"),
                    if (order.lemonBlackTeaYeaGuo != 0)
                      Text("檸檬紅茶椰果: ${order.lemonBlackTeaYeaGuo}"),
                    if (order.coffeeIceL != 0)
                      Text("咖啡冰(大杯): ${order.coffeeIceL}"),
                    if (order.coffeeIceS != 0)
                      Text("咖啡冰(小杯): ${order.coffeeIceS}"),
                    if (order.dh1YRB != 0)
                      Text("豆花 - 糖水 - 大薏仁 紅豆 珍珠: ${order.dh1YRB}"),
                    if (order.dh2YRB != 0)
                      Text("豆花 - 微糖豆漿 - 大薏仁 紅豆 珍珠: ${order.dh2YRB}"),
                    if (order.dh3YRB != 0)
                      Text("豆花 - 無糖豆漿 - 大薏仁 紅豆 珍珠: ${order.dh3YRB}"),
                    if (order.dh1YsRB != 0)
                      Text("豆花 - 糖水 - 小薏仁 紅豆 珍珠: ${order.dh1YsRB}"),
                    if (order.dh2YsRB != 0)
                      Text("豆花 - 微糖豆漿 - 小薏仁 紅豆 珍珠: ${order.dh2YsRB}"),
                    if (order.dh3YsRB != 0)
                      Text("豆花 - 無糖豆漿 - 小薏仁 紅豆 珍珠: ${order.dh3YsRB}"),
                    if (order.dh1YYsR != 0)
                      Text("豆花 - 糖水 - 大薏仁 小薏仁 紅豆: ${order.dh1YYsR}"),
                    if (order.dh2YYsR != 0)
                      Text("豆花 - 微糖豆漿 - 大薏仁 小薏仁 紅豆: ${order.dh2YYsR}"),
                    if (order.dh3YYsR != 0)
                      Text("豆花 - 無糖豆漿 - 大薏仁 小薏仁 紅豆: ${order.dh3YYsR}"),
                    if (order.dh1YYsB != 0)
                      Text("豆花 - 糖水 - 大薏仁 小薏仁 珍珠: ${order.dh1YYsB}"),
                    if (order.dh2YYsB != 0)
                      Text("豆花 - 微糖豆漿 - 大薏仁 小薏仁 珍珠: ${order.dh2YYsB}"),
                    if (order.dh3YYsB != 0)
                      Text("豆花 - 無糖豆漿 - 大薏仁 小薏仁 珍珠: ${order.dh3YYsB}"),
                    if (order.vermicelliL != 0)
                      Text("炒米粉葷: ${order.vermicelliL}"),
                    if (order.vermicelliS != 0)
                      Text("炒米粉素: ${order.vermicelliS}"),
                    if (order.eggCake != 0)
                      Text("粉漿蛋餅: ${order.eggCake}"),
                    if (order.eggCakeC != 0)
                      Text("粉漿蛋餅 + 玉米: ${order.eggCakeC}"),
                  ],
                ),
              ),
            ],
          )
        );
      }
    );
  }

  Widget genUncheckedOrderList() {
    if (uncheckedOrders.isEmpty) {
      return Center(child: Text("沒有訂單!!!!"));
    }

    return ListView.builder(
        itemCount: uncheckedOrders.length,
        itemBuilder: (context, index) {
          final order = uncheckedOrders[index];
          return Card(
              child: Column(
                children: [
                  ListTile(
                    title: Text('訂單編號: ${order.id}'),
                    subtitle: Row(
                      children: [
                        Text('自訂編號: ${order.idCommon}'),
                        SizedBox(width: 20),
                        Text('總金額: ${order.totalAmount}'),
                      ],
                    ),
                    trailing: SizedBox(
                      width: 100,
                      child: Row(
                        children: [
                          IconButton(onPressed: () {
                            showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                      title: Text('刪除訂單'),
                                      content: Text('確定要刪除這個訂單嗎?'),
                                      actions: [
                                        TextButton(
                                          child: Text('取消'),
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                        ),
                                        TextButton(
                                            child: Text('確定'),
                                            onPressed: () async {
                                              Response response = await post(Uri.parse('https://ordering.yeyue.org/reject_order'), headers: {"Content-Type": "application/json"}, body: json.encode({"id" :order.id,"auth": AuthId}));
                                              if (response.statusCode == 200) {
                                                _initializeOrders();
                                              } else {
                                                showDialog(context: context, builder: (BuildContext context) {
                                                  return AlertDialog(
                                                      title: Text('錯誤'),
                                                      content: Column(
                                                        children: [
                                                          Text(response.statusCode.toString()),
                                                          Text(response.body)
                                                        ],
                                                      ),
                                                      actions: [
                                                        TextButton(
                                                          child: Text('確定'),
                                                          onPressed: () {
                                                            Navigator.of(context).pop();
                                                          },
                                                        )
                                                      ]
                                                  );
                                                });
                                              }
                                            }
                                        )
                                      ]
                                  );
                                }
                            );
                          }, icon: Icon(Icons.delete),),
                          IconButton(icon: Icon(Icons.check), onPressed: () async {
                            Response response = await post(Uri.parse('https://ordering.yeyue.org/check_order'), headers: {"Content-Type": "application/json"}, body: json.encode({"id" :order.id,"auth": AuthId}));
                            if (response.statusCode == 200) {
                              _initializeOrders();
                            } else {
                              showDialog(context: context, builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text('錯誤'),
                                  content: Column(
                                    children: [
                                      Text(response.statusCode.toString()),
                                      Text(response.body)
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      child: Text('確定'),
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                    ),
                                  ],
                                );
                              });
                            }
                          },),
                        ],
                      ),
                    )
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (order.blackTea != 0)
                          Text("紅茶: ${order.blackTea}"),
                        if (order.blackTeaYeaGuo != 0)
                          Text("紅茶椰果: ${order.blackTeaYeaGuo}"),
                        if (order.blackTeaIce != 0)
                          Text("紅茶冰: ${order.blackTeaIce}"),
                        if (order.dongGuaTea != 0)
                          Text("冬瓜茶: ${order.dongGuaTea}"),
                        if (order.dongGuaTeaYeaGuo != 0)
                          Text("冬瓜茶椰果: ${order.dongGuaTeaYeaGuo}"),
                        if (order.lemonBlackTea != 0)
                          Text("檸檬紅茶: ${order.lemonBlackTea}"),
                        if (order.lemonBlackTeaYeaGuo != 0)
                          Text("檸檬紅茶椰果: ${order.lemonBlackTeaYeaGuo}"),
                        if (order.coffeeIceL != 0)
                          Text("咖啡冰(大杯): ${order.coffeeIceL}"),
                        if (order.coffeeIceS != 0)
                          Text("咖啡冰(小杯): ${order.coffeeIceS}"),
                        if (order.dh1YRB != 0)
                          Text("豆花 - 糖水 - 大薏仁 紅豆 珍珠: ${order.dh1YRB}"),
                        if (order.dh2YRB != 0)
                          Text("豆花 - 微糖豆漿 - 大薏仁 紅豆 珍珠: ${order.dh2YRB}"),
                        if (order.dh3YRB != 0)
                          Text("豆花 - 無糖豆漿 - 大薏仁 紅豆 珍珠: ${order.dh3YRB}"),
                        if (order.dh1YsRB != 0)
                          Text("豆花 - 糖水 - 小薏仁 紅豆 珍珠: ${order.dh1YsRB}"),
                        if (order.dh2YsRB != 0)
                          Text("豆花 - 微糖豆漿 - 小薏仁 紅豆 珍珠: ${order.dh2YsRB}"),
                        if (order.dh3YsRB != 0)
                          Text("豆花 - 無糖豆漿 - 小薏仁 紅豆 珍珠: ${order.dh3YsRB}"),
                        if (order.dh1YYsR != 0)
                          Text("豆花 - 糖水 - 大薏仁 小薏仁 紅豆: ${order.dh1YYsR}"),
                        if (order.dh2YYsR != 0)
                          Text("豆花 - 微糖豆漿 - 大薏仁 小薏仁 紅豆: ${order.dh2YYsR}"),
                        if (order.dh3YYsR != 0)
                          Text("豆花 - 無糖豆漿 - 大薏仁 小薏仁 紅豆: ${order.dh3YYsR}"),
                        if (order.dh1YYsB != 0)
                          Text("豆花 - 糖水 - 大薏仁 小薏仁 珍珠: ${order.dh1YYsB}"),
                        if (order.dh2YYsB != 0)
                          Text("豆花 - 微糖豆漿 - 大薏仁 小薏仁 珍珠: ${order.dh2YYsB}"),
                        if (order.dh3YYsB != 0)
                          Text("豆花 - 無糖豆漿 - 大薏仁 小薏仁 珍珠: ${order.dh3YYsB}"),
                        if (order.vermicelliL != 0)
                          Text("炒米粉葷: ${order.vermicelliL}"),
                        if (order.vermicelliS != 0)
                          Text("炒米粉素: ${order.vermicelliS}"),
                        if (order.eggCake != 0)
                          Text("粉漿蛋餅: ${order.eggCake}"),
                        if (order.eggCakeC != 0)
                          Text("粉漿蛋餅 + 玉米: ${order.eggCakeC}"),
                      ],
                    ),
                  ),
                ],
              )
          );
        }
    );
  }
}

class Order {
  final int id;
  final bool complete;
  final bool checked;
  final int idCommon;
  final int blackTea;
  final int blackTeaYeaGuo;
  final int dongGuaTea;
  final int dongGuaTeaYeaGuo;
  final int blackTeaIce;
  final int coffeeIceL;
  final int coffeeIceS;

  final int dh1YYsR;
  final int dh2YYsR;
  final int dh3YYsR;

  final int dh1YYsB;
  final int dh2YYsB;
  final int dh3YYsB;

  final int dh1YRB;
  final int dh2YRB;
  final int dh3YRB;

  final int dh1YsRB;
  final int dh2YsRB;
  final int dh3YsRB;

  final int vermicelliL;
  final int vermicelliS;
  final int eggCake;
  final int eggCakeC;
  final int set1;
  final int set2;
  final int set3;
  final int lemonBlackTea;
  final int lemonBlackTeaYeaGuo;

  Order({
    required this.id,
    required this.idCommon,
    required this.checked,
    required this.complete,
    required this.blackTea,
    required this.blackTeaYeaGuo,
    required this.dongGuaTea,
    required this.dongGuaTeaYeaGuo,
    required this.blackTeaIce,
    required this.coffeeIceL,
    required this.coffeeIceS,
    required this.dh1YYsR,
    required this.dh2YYsR,
    required this.dh3YYsR,
    required this.dh1YYsB,
    required this.dh2YYsB,
    required this.dh3YYsB,
    required this.dh1YRB,
    required this.dh2YRB,
    required this.dh3YRB,
    required this.dh1YsRB,
    required this.dh2YsRB,
    required this.dh3YsRB,
    required this.vermicelliL,
    required this.vermicelliS,
    required this.eggCake,
    required this.eggCakeC,
    required this.set1,
    required this.set2,
    required this.set3,
    required this.lemonBlackTea,
    required this.lemonBlackTeaYeaGuo,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      idCommon: json['id_common'],
      checked: json['checked'],
      complete: json['complete'],
      blackTea: json['black_tea'],
      blackTeaYeaGuo: json['black_tea_yea_guo'],
      dongGuaTea: json['dong_gua_tea'],
      dongGuaTeaYeaGuo: json['dong_gua_tea_yea_guo'],
      blackTeaIce: json['black_tea_ice'],
      coffeeIceL: json['coffee_ice_l'],
      coffeeIceS: json['coffee_ice_s'],
      dh1YYsR: json['DH_1_YYsR'],
      dh2YYsR: json['DH_2_YYsR'],
      dh3YYsR: json['DH_3_YYsR'],
      dh1YYsB: json['DH_1_YYsB'],
      dh2YYsB: json['DH_2_YYsB'],
      dh3YYsB: json['DH_3_YYsB'],
      dh1YRB: json['DH_1_YRB'],
      dh2YRB: json['DH_2_YRB'],
      dh3YRB: json['DH_3_YRB'],
      dh1YsRB: json['DH_1_YsRB'],
      dh2YsRB: json['DH_2_YsRB'],
      dh3YsRB: json['DH_3_YsRB'],
      vermicelliL: json['vermicelli_l'],
      vermicelliS: json['vermicelli_s'],
      eggCake: json['egg_cake'],
      eggCakeC: json['egg_cake_c'],
      set1: json['set_1'],
      set2: json['set_2'],
      set3: json['set_3'],
      lemonBlackTea: json['LMBT'],
      lemonBlackTeaYeaGuo: json['LMBTYG'],
    );
  }

  int get totalAmount {
    return blackTea * 35 +
        blackTeaYeaGuo * 40 +
        dongGuaTea * 35 +
        dongGuaTeaYeaGuo * 40 +
        blackTeaIce * 35 +
        coffeeIceL * 50 +
        coffeeIceS * 45 +
        dh1YYsR * 40 +
        dh2YYsR * 40 +
        dh3YYsR * 40 +
        dh1YYsB * 40 +
        dh2YYsB * 40 +
        dh3YYsB * 40 +
        dh1YRB * 40 +
        dh2YRB * 40 +
        dh3YRB * 40 +
        dh1YsRB * 40 +
        dh2YsRB * 40 +
        dh3YsRB * 40 +
        vermicelliL * 60 +
        vermicelliS * 60 +
        eggCake * 40 +
        eggCakeC * 45 -
        set1 * 10 -
        set2 * 35 -
        set3 * 15 +
        lemonBlackTea * 45 +
    lemonBlackTeaYeaGuo * 50;
  }
}

// 创建一个辅助类用于存储菜品名称和数量
class OrderItem {
  final String name;
  final int count;

  OrderItem(this.name, this.count);
}
