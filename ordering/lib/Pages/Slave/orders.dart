//slave's
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'dart:convert';
import 'package:ordering/Services/preferences.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  List<Order> orders = [];
  late bool DrinkView;
  late bool DouHuaView;
  late bool VermicelliView;
  late bool EggCakeView;

  List<int> noWantToSee = [];

  @override
  void initState() {
    super.initState();
    DrinkView = Preferences().getDrinkView();
    DouHuaView = Preferences().getDouHuaView();
    VermicelliView = Preferences().getVermicelliView();
    EggCakeView = Preferences().getEggCakeView();
    _initNoWantToSeeList();
    _initializeOrders();
  }

  void _initNoWantToSeeList() {
    List<String> aaa = Preferences().getOrderNoWantToSee();
    for (String i in aaa) {
      noWantToSee.add(int.parse(i));
    }
  }

  void _initializeOrders() async {
    final fetchedOrders = await fetchOrders();
    setState(() {
      orders = fetchedOrders;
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
        ),
        body: Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  genOrderTotalList(),
                  Expanded(
                    child: genOrderList(),
                  ),
                ]
            )
        )
    );
  }

  Future<List<Order>> fetchOrders() async {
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
      throw Exception('Failed to load orders');
    }
  }

  Widget genOrderTotalList() {
    if (orders.isEmpty) {
      return Center(child: Text("沒有訂單!!!!"));
    }

    // 计算所有豆花的总数量
    int totalDouHua = orders.map((order) =>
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

    List<OrderItem> orderItems = [];

    if (DrinkView == true) {
      orderItems.add(OrderItem("紅茶", orders.map((order) => order.blackTea).reduce((a, b) => a + b)));
      orderItems.add(OrderItem("紅茶加椰果", orders.map((order) => order.blackTeaYeaGuo).reduce((a, b) => a + b)));
      orderItems.add(OrderItem("冬瓜茶", orders.map((order) => order.dongGuaTea).reduce((a, b) => a + b)));
      orderItems.add(OrderItem("冬瓜茶加椰果", orders.map((order) => order.dongGuaTeaYeaGuo).reduce((a, b) => a + b)));
      orderItems.add(OrderItem("紅茶冰", orders.map((order) => order.blackTeaIce).reduce((a, b) => a + b)));
      orderItems.add(OrderItem("咖啡冰", orders.map((order) => order.coffeeIceL + order.coffeeIceS).reduce((a, b) => a + b)));
      orderItems.add(OrderItem("檸檬紅茶", orders.map((order) => order.lemonBlackTea).reduce((a, b) => a + b)));
      orderItems.add(OrderItem("檸檬紅茶加椰果", orders.map((order) => order.lemonBlackTeaYeaGuo).reduce((a, b) => a + b)));
    }

    if (DouHuaView == true) {
      orderItems.add(OrderItem("豆花", totalDouHua));
    }

    if (VermicelliView == true) {
      orderItems.add(OrderItem("米粉葷", orders.map((order) => order.vermicelliL).reduce((a, b) => a + b)));
      orderItems.add(OrderItem("米粉素", orders.map((order) => order.vermicelliS).reduce((a, b) => a + b)));
    }

    if (EggCakeView == true) {
      orderItems.add(OrderItem("粉漿蛋餅", orders.map((order) => order.eggCake).reduce((a, b) => a + b)));
      orderItems.add(OrderItem("粉漿蛋餅(加玉米)", orders.map((order) => order.eggCakeC).reduce((a, b) => a + b)));
    }

    // 筛选出有数量的菜品
    List<OrderItem> validItems = orderItems.where((item) => (item.count > 0)).toList();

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

  Widget genOrderList() {
    if (orders.isEmpty) {
      return Center(child: Text("沒有訂單!!!!"));
    }

    // 过滤掉不想看的订单ID
    List<Order> filteredOrders = orders.where((order) => !noWantToSee.contains(order.id)).toList();
    
    // 如果过滤后没有订单，显示提示
    if (filteredOrders.isEmpty) {
      return Center(child: Text("沒有符合條件的訂單!"));
    }

    return ListView.builder(
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        final order = filteredOrders[index];

        // 判断该订单在当前筛选条件下是否有内容可显示
        bool hasVisibleContent = false;
        
        // 检查饮料
        if (DrinkView) {
          hasVisibleContent = hasVisibleContent || 
              order.blackTea > 0 || 
              order.blackTeaYeaGuo > 0 || 
              order.dongGuaTea > 0 || 
              order.dongGuaTeaYeaGuo > 0 ||
              order.blackTeaIce > 0 ||
              order.coffeeIceL > 0 || 
              order.coffeeIceS > 0 || 
              order.lemonBlackTea > 0 ||
              order.lemonBlackTeaYeaGuo > 0;
        }
        
        // 检查豆花
        if (DouHuaView) {
          hasVisibleContent = hasVisibleContent || 
              order.dh1YYsR > 0 || 
              order.dh2YYsR > 0 || 
              order.dh3YYsR > 0 ||
              order.dh1YYsB > 0 || 
              order.dh2YYsB > 0 || 
              order.dh3YYsB > 0 ||
              order.dh1YRB > 0 || 
              order.dh2YRB > 0 || 
              order.dh3YRB > 0 ||
              order.dh1YsRB > 0 || 
              order.dh2YsRB > 0 || 
              order.dh3YsRB > 0 ;
        }
        
        // 检查米粉
        if (VermicelliView) {
          hasVisibleContent = hasVisibleContent || 
              order.vermicelliL > 0 || 
              order.vermicelliS > 0;
        }
        
        // 检查蛋饼
        if (EggCakeView) {
          hasVisibleContent = hasVisibleContent || 
              order.eggCake > 0 || 
              order.eggCakeC > 0;
        }
        
        // 如果该订单在当前筛选条件下没有内容可显示，则跳过
        if (!hasVisibleContent) {
          // 返回一个空的组件，不占用空间
          return SizedBox.shrink();
        }

        return Card(
          child: Column(
            children: [
              ListTile(
                title: Text('訂單編號: ${order.id}'),
                trailing: IconButton(
                  icon: Icon(Icons.check),
                  onPressed: () {
                    noWantToSee.add(order.id);
                    Preferences().setOrderNoWantToSee(noWantToSee.map((e) => e.toString()).toList());
                    setState(() {});
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (DrinkView) ...[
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
                    ],
                    if (DouHuaView) ...[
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
                    ],
                    if (VermicelliView) ...[
                      if (order.vermicelliL != 0)
                        Text("炒米粉葷: ${order.vermicelliL}"),
                      if (order.vermicelliS != 0)
                        Text("炒米粉素: ${order.vermicelliS}"),
                    ],
                    if (EggCakeView) ...[
                      if (order.eggCake != 0)
                        Text("粉漿蛋餅: ${order.eggCake}"),
                      if (order.eggCakeC != 0)
                        Text("粉漿蛋餅 + 玉米: ${order.eggCakeC}"),
                    ]
                  ],
                ),
              ),
            ],
          )
        );
      },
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
        blackTeaYeaGuo * 45 +
        dongGuaTea * 35 +
        dongGuaTeaYeaGuo * 45 +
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
        lemonBlackTea * 40 +
        lemonBlackTeaYeaGuo * 50;
  }
}

// 创建一个辅助类用于存储菜品名称和数量
class OrderItem {
  final String name;
  final int count;

  OrderItem(this.name, this.count);
}
