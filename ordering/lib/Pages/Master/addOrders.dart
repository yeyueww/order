import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class AddOrder extends StatefulWidget {
  const AddOrder({super.key});

  @override
  State<AddOrder> createState() => _AddOrderState();
}

class _AddOrderState extends State<AddOrder> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late bool BT_yeaGuo;
  late bool BTE;
  late bool DG_yeaGuo;
  late bool DGE;
  late bool DH_suger;
  late bool DH_less_suger_soy;
  late bool DH_no_suger_soy;
  late int DH_redBean;
  late int DH_yiRen;
  late int DH_yiRen_S;
  late int DH_Bubbles;
  late bool VM_L;
  late bool VM_S;
  late bool ECC;

  late bool coffeeL;
  late bool coffeeS;

  late int coffee;

  late bool yeaGuoE;
  late Order order;

  late int DH;
  late int BT;
  late int BTI;
  late int DG;
  late int VM;
  late int EC;
  late int SC;

  late int BT_YeaGuo;
  late int DG_YeaGuo;

  //蓋聚物之夭美 (豆花&(紅茶|冬瓜茶))
  late int Set_1;

  //鐘鼓饌玉不足貴 (米粉+豆花+紅茶/冬瓜茶)
  late int Set_2;

  //共飲長江水 (紅茶/冬瓜茶 任選 共四杯)
  late int Set_3;


  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    BT_yeaGuo = false;
    BTE = false;
    DG_yeaGuo = false;
    DGE = false;
    DH_suger = false;
    DH_less_suger_soy = false;
    DH_no_suger_soy = false;
    DH_redBean = 0;
    DH_yiRen_S = 0;
    DH_yiRen =0;
    DH_Bubbles = 0;
    VM_L = false;
    VM_S = false;
    yeaGuoE = false;
    ECC = false;
    DH = 0;
    BT = 0;
    BTI = 0;
    DG = 0;
    VM = 0;
    EC = 0;
    SC = 0;
    Set_1 = 0;
    Set_2 = 0;
    Set_3 = 0;
    BT_YeaGuo = 0;
    DG_YeaGuo = 0;
    coffeeL = false;
    coffeeS = false;
    coffee = 0;
    order = Order();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('新增訂單')),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
          Tab(text: "飲料", icon: Icon(Icons.local_drink)),
          Tab(text: "主餐", icon: Icon(Icons.rice_bowl)),
          Tab(text: "套餐", icon: Icon(Icons.fastfood)),
        ]),
      ),
      body: Column(
        children: [
          Expanded(child: TabBarView(
              controller: _tabController,
              children: [
                ListView(
                    children: Drinks()
                ),
                ListView(
                    children: MainDishes()
                ),
                ListView(
                    children: Sets()
                )
              ]),
          ),

          // Expanded(
          //     child: ListView.builder(
          //     padding: EdgeInsets.all(8.0),
          //     itemCount: Items().length,
          //     itemBuilder: (context, index) {
          //       return Items()[index];
          //     })
          // ),
          OutlinedButton(onPressed: () {
            showDialog(context: context, builder: (BuildContext context) {
              return AlertDialog(
                title: Text("餐點如下"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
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
                    Text("總金額: ${order.totalAmount}"),
                    TextField(
                      decoration: InputDecoration(
                        labelText: "自訂訂單編號",
                        hintText: "請輸入訂單編號",
                      ),
                      onChanged: (value) {
                        order.idCommon = int.tryParse(value) ?? 0;
                      },
                    )
                  ]
                ),
                actions: [
                  TextButton(onPressed: () {
                    Navigator.of(context).pop();
                  }, child: Text("Cancel")),
                  TextButton(onPressed: () async {
                    if (order.idCommon != 0) {
                      Response result = await post(Uri.parse("https://ordering.yeyue.org/add_orders"), headers: {"Content-Type": "application/json"}, body: json.encode(order.toJson()));
                      Navigator.of(context).pop();
                      if (result.statusCode == 201) {
                        showDialog(context: context, builder: (BuildContext context) {
                          order = Order();
                          return AlertDialog(
                            title: Text("訂單已送出"),
                            actions: [
                              TextButton(onPressed: () {
                                Navigator.of(context).pop();
                              }, child: Text("OK"))
                            ],
                          );
                        });
                      } else {
                        showDialog(context: context, builder: (BuildContext context) {
                          return AlertDialog(
                              title: Text("訂單送出失敗"),
                              content: Column(
                                children: [
                                  Text(result.statusCode.toString()),
                                  Text(result.body),
                                ],
                              ),
                              actions: [
                                TextButton(onPressed: () {
                                  Navigator.of(context).pop();
                                }, child: Text("OK"))
                              ]
                          );
                        });
                      }
                    } else {
                      showDialog(context: context, builder: (context) {
                        return AlertDialog(
                          title: Text("請輸入訂單編號"),
                          actions: [
                            TextButton(onPressed: () {
                              Navigator.of(context).pop();
                            }, child: Text("OK"))
                          ],
                        );
                      });
                    }
                  }, child: Text("OK"))
                ],
              );
            });
          }, child: Text("送出訂單"))
        ],
      )
    );
  }

  List<Card> Drinks() {
    return [
      Card.outlined(
          child: Container(
              padding: EdgeInsets.all(8.0),
              child: Column(
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            color: Colors.pinkAccent,
                            child: Text("紅茶"),
                          )
                        ]
                    ),
                    Row(
                      children: [
                        OutlinedButton(onPressed: () {
                          setState(() {
                            BT_yeaGuo = !BT_yeaGuo;
                          });
                        },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                                BT_yeaGuo ? Colors.blue : Colors.white),
                            foregroundColor: MaterialStateProperty.all(
                                BT_yeaGuo ? Colors.white : Colors.black),
                          ),
                          child: Text("加椰果"),
                        ),
                      ],
                    ),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(onPressed: () {
                            setState(() {
                              if (BT >= 1) {
                                BT -= 1;
                              }
                            });
                          }, child: Icon(Icons.minimize_outlined)),
                          SizedBox(
                            width: 10,
                          ),
                          Text(BT.toString()),
                          SizedBox(
                            width: 10,
                          ),
                          OutlinedButton(onPressed: () {
                            setState(() {
                              BT += 1;
                            });
                          }, child: Icon(Icons.add)),
                          SizedBox(
                            width: 10,
                          ),
                          OutlinedButton(onPressed: () {
                            if (BT != 0) {
                              if (BT_yeaGuo) {
                                order.blackTeaYeaGuo += BT;
                              } else {
                                order.blackTea += BT;
                              }
                              reloadSelect();
                              setState(() {});
                            }
                          }, child: Text("Add"))
                        ]
                    )
                  ]
              )
          )
      ),
      Card.outlined(
          child: Container(
              padding: EdgeInsets.all(8.0),
              child: Column(
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            color: Colors.pinkAccent,
                            child: Text("冬瓜茶"),
                          )
                        ]
                    ),
                    Row(
                      children: [
                        OutlinedButton(onPressed: () {
                          setState(() {
                            DG_yeaGuo = !DG_yeaGuo;
                          });
                        },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                                DG_yeaGuo ? Colors.blue : Colors.white),
                            foregroundColor: MaterialStateProperty.all(
                                DG_yeaGuo ? Colors.white : Colors.black),
                          ),
                          child: Text("加椰果"),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        OutlinedButton(onPressed: () {
                          setState(() {
                            if (DG >= 1) {
                              DG -= 1;
                            }
                          });
                        }, child: Icon(Icons.minimize_outlined)),
                        SizedBox(
                          width: 10,
                        ),
                        Text(DG.toString()),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          setState(() {
                            DG += 1;
                          });
                        }, child: Icon(Icons.add)),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          if (DG != 0) {
                            if (DG_yeaGuo) {
                              order.dongGuaTeaYeaGuo += DG;
                            } else {
                              order.dongGuaTea += DG;
                            }
                            reloadSelect();
                            setState(() {});
                          }
                        }, child: Text("Add"))
                      ],
                    )
                  ]
              )
          )
      ),
      Card.outlined(
          child: Container(
              padding: EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          color: Colors.pinkAccent,
                          child: Text("紅茶冰"),
                        )
                      ]
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(onPressed: () {
                        if (BTI >= 1) {
                          setState(() {
                            BTI -= 1;
                          });
                        }
                      }, child: Icon(Icons.minimize_outlined)),
                      SizedBox(
                        width: 10,
                      ),
                      Text(BTI.toString()),
                      SizedBox(
                        width: 10,
                      ),
                      OutlinedButton(onPressed: () {
                        setState(() {
                          BTI += 1;
                        });
                      }, child: Icon(Icons.add)),
                      SizedBox(
                        width: 10,
                      ),
                      OutlinedButton(onPressed: () {
                        if (BTI != 0) {
                          order.blackTeaIce += BTI;
                          reloadSelect();
                          setState(() {});
                        }
                      }, child: Text("Add"))
                    ],
                  )
                ],
              )
          )
      ),
      Card.outlined(
          child: Container(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      color: Colors.pinkAccent,
                      child: Text("檸檬紅茶"),
                    )
                  ],
                ),
                Row(
                  children: [
                    OutlinedButton(onPressed: () {
                      setState(() {
                        yeaGuoE = !yeaGuoE;
                      });
                    },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                            yeaGuoE ? Colors.blue : Colors.white),
                        foregroundColor: MaterialStateProperty.all(
                            yeaGuoE ? Colors.white : Colors.black),
                      ),
                      child: Text("加椰果"),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(onPressed: () {
                      if (SC >= 1) {
                        setState(() {
                          SC -= 1;
                        });
                      }
                    }, child: Icon(Icons.minimize_outlined)),
                    SizedBox(
                      width: 10,
                    ),
                    Text(SC.toString()),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      setState(() {
                        SC += 1;
                      });
                    }, child: Icon(Icons.add)),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      if (SC != 0) {
                        if (yeaGuoE) {
                          setState(() {
                            order.lemonBlackTeaYeaGuo += SC;
                          });
                        } else {
                          setState(() {
                            order.lemonBlackTea += SC;
                          });
                        }
                        reloadSelect();
                        setState(() {});
                      }
                    }, child: Text("Add"))
                  ],
                )
              ],
            ),
          )
      ),
      Card.outlined(
          child: Container(
              padding: EdgeInsets.all(8.0),
              child: Column(
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                              color: Colors.pinkAccent,
                              child: Text("咖啡冰")
                          )
                        ]
                    ),
                    Row(
                      children: [
                        OutlinedButton(onPressed: () {
                          coffeeL = !coffeeL;
                          if (coffeeS) {
                            coffeeS = !coffeeS;
                          }
                          setState(() {});
                        },style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                              coffeeL ? Colors.blue : Colors.white),
                          foregroundColor: MaterialStateProperty.all(
                              coffeeL ? Colors.white : Colors.black),
                        ), child: Text("大杯")),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          coffeeS = !coffeeS;
                          if (coffeeL) {
                            coffeeL = !coffeeL;
                          }
                          setState(() {});
                        },style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                              coffeeS ? Colors.blue : Colors.white),
                          foregroundColor: MaterialStateProperty.all(
                              coffeeS ? Colors.white : Colors.black),
                        ), child: Text("小杯")),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        OutlinedButton(onPressed: () {
                          setState(() {
                            if (coffee >= 1) {
                              coffee -= 1;
                            }
                          });
                        }, child: Icon(Icons.minimize_outlined)),
                        SizedBox(
                          width: 10,
                        ),
                        Text(coffee.toString()),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          setState(() {
                            coffee += 1;
                          });
                        }, child: Icon(Icons.add)),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          if (coffee != 0) {
                            if (coffeeL) {
                              order.coffeeIceL += coffee;
                            } else if (coffeeS) {
                              order.coffeeIceS += coffee;
                            }
                            reloadSelect();
                            setState(() {});
                          }
                        }, child: Text("Add"))
                      ],
                    )
                  ]
              )
          )
      ),
    ];
  }

  List<Card> MainDishes() {
    return [
      Card.outlined(
          child: Container(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      color: Colors.pinkAccent,
                      child: Text("豆花"),
                    ),

                  ],
                ),
                Row(
                  children: [
                    OutlinedButton(onPressed: () {
                      setState(() {
                        DH_suger = !DH_suger;
                      });
                      if (DH_less_suger_soy) {
                        setState(() {
                          DH_less_suger_soy = !DH_less_suger_soy;
                        });
                      }
                      if (DH_no_suger_soy) {
                        setState(() {
                          DH_no_suger_soy = !DH_no_suger_soy;
                        });
                      }
                    },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                            DH_suger ? Colors.blue : Colors.white),
                        foregroundColor: MaterialStateProperty.all(
                            DH_suger ? Colors.white : Colors.black),
                      ),
                      child: Text("糖水"),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      setState(() {
                        DH_less_suger_soy = !DH_less_suger_soy;
                      });
                      if (DH_suger) {
                        setState(() {
                          DH_suger = !DH_suger;
                        });
                      }
                      if (DH_no_suger_soy) {
                        setState(() {
                          DH_no_suger_soy = !DH_no_suger_soy;
                        });
                      }
                    },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                            DH_less_suger_soy ? Colors.blue : Colors.white),
                        foregroundColor: MaterialStateProperty.all(
                            DH_less_suger_soy ? Colors.white : Colors.black),
                      ),
                      child: Text("微糖豆漿"),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      setState(() {
                        DH_no_suger_soy = !DH_no_suger_soy;
                      });
                      if (DH_suger) {
                        setState(() {
                          DH_suger = !DH_suger;
                        });
                      }
                      if (DH_less_suger_soy) {
                        setState(() {
                          DH_less_suger_soy = !DH_less_suger_soy;
                        });
                      }
                    },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                            DH_no_suger_soy ? Colors.blue : Colors.white),
                        foregroundColor: MaterialStateProperty.all(
                            DH_no_suger_soy ? Colors.white : Colors.black),
                      ),
                      child: Text("無糖豆漿"),
                    ),
                  ],
                ),
                Row(
                  children: [
                    OutlinedButton(onPressed: () {
                      if (DH_redBean == 1) {
                        setState(() {
                          DH_redBean = 0;
                        });
                      } else {
                        setState(() {
                          DH_redBean = 1;
                        });
                      }
                    },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                            DH_redBean == 1 ? Colors.blue : Colors.white),
                        foregroundColor: MaterialStateProperty.all(
                            DH_redBean == 1? Colors.white : Colors.black),
                      ),
                      child: Text("紅豆"),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      if (DH_Bubbles == 1) {
                        setState(() {
                          DH_Bubbles = 0;
                        });
                      } else {
                        setState(() {
                          DH_Bubbles = 1;
                        });
                      }
                    },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                            DH_Bubbles == 1 ? Colors.blue : Colors.white),
                        foregroundColor: MaterialStateProperty.all(
                            DH_Bubbles == 1 ? Colors.white : Colors.black),
                      ),
                      child: Text("珍珠"),
                    ),
                  ],
                ),
                Row(
                  children: [
                    OutlinedButton(onPressed: () {
                      if (DH_yiRen == 1) {
                        DH_yiRen = 0;
                      } else {
                        DH_yiRen = 1;
                      };
                      setState(() {});
                    },style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_yiRen == 1 ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_yiRen == 1 ? Colors.white : Colors.black),
                    ), child: Text("大薏仁")),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      if (DH_yiRen_S == 1) {
                        setState(() {
                          DH_yiRen_S = 0;
                        });
                      } else {
                        setState(() {
                          DH_yiRen_S = 1;
                        });
                      }
                    },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                            DH_yiRen_S == 1 ? Colors.blue : Colors.white),
                        foregroundColor: MaterialStateProperty.all(
                            DH_yiRen_S == 1 ? Colors.white : Colors.black),
                      ),
                      child: Text("小薏仁"),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(onPressed: () {
                      setState(() {
                        if (DH >= 1) {
                          DH -= 1;
                        }
                      });
                    }, child: Icon(Icons.minimize_outlined)),
                    SizedBox(
                      width: 10,
                    ),
                    Text(DH.toString()),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      setState(() {
                        DH += 1;
                      });
                    }, child: Icon(Icons.add)),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      if ((DH_suger || DH_less_suger_soy || DH_no_suger_soy) != false) {
                        if ((DH_yiRen + DH_yiRen_S + DH_redBean + DH_Bubbles) != 0 && (DH_yiRen + DH_yiRen_S + DH_redBean + DH_Bubbles) %3  == 0) {
                            if(DH_suger) {
                              switch((DH_yiRen,DH_yiRen_S,DH_redBean,DH_Bubbles)) {
                                case(1,1,1,0): order.dh1YYsR += DH;
                                case(1,1,0,1): order.dh1YYsB += DH;
                                case(1,0,1,1): order.dh1YRB  += DH;
                                case(0,1,1,1): order.dh1YsRB += DH;
                              }
                            }
                            if(DH_less_suger_soy) {
                              switch((DH_yiRen,DH_yiRen_S,DH_redBean,DH_Bubbles)) {
                                case(1,1,1,0): order.dh2YYsR += DH;
                                case(1,1,0,1): order.dh2YYsB += DH;
                                case(1,0,1,1): order.dh2YRB  += DH;
                                case(0,1,1,1): order.dh2YsRB += DH;
                              }
                            }
                            if(DH_no_suger_soy) {
                              switch((DH_yiRen,DH_yiRen_S,DH_redBean,DH_Bubbles)) {
                                case(1,1,1,0): order.dh3YYsR += DH;
                                case(1,1,0,1): order.dh3YYsB += DH;
                                case(1,0,1,1): order.dh3YRB  += DH;
                                case(0,1,1,1): order.dh3YsRB += DH;
                              }
                            }
                            reloadSelect();
                            setState(() {});
                        } else {
                          showDialog(context: context, builder: (context) {
                            return AlertDialog(
                              title: Text("請選擇豆花的料"),
                              actions: [
                                TextButton(onPressed: () {
                                  Navigator.pop(context);
                                }, child: Text("Ok"))
                              ],
                            );
                          });
                        }
                      } else {
                        showDialog(context: context, builder: (context) {
                          return AlertDialog(
                            title: Text("請選擇豆花的湯底"),
                            actions: [
                              TextButton(onPressed: () {
                                Navigator.pop(context);
                              }, child: Text("Ok"))
                            ],
                          );
                        });
                      }
                    }, child: Text("Add"))
                  ],
                ),
              ],
            ),
          )
      ),
      Card.outlined(
        child: Container(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    color: Colors.pinkAccent,
                    child: Text("炒米粉"),
                  )
                ],
              ),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    setState(() {
                      VM_L = !VM_L;
                      if (VM_S) {
                        VM_S = !VM_S;
                      }
                    });
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          VM_L ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          VM_L ? Colors.white : Colors.black),
                    ),
                    child: Text("葷"),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    setState(() {
                      VM_S = !VM_S;
                    });
                    if (VM_L) {
                      setState(() {
                        VM_L = !VM_L;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          VM_S ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          VM_S ? Colors.white : Colors.black),
                    ),
                    child: Text("素"),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(onPressed: () {
                    setState(() {
                      if (VM >= 1) {
                        VM -= 1;
                      }
                    });
                  }, child: Icon(Icons.minimize_outlined)),
                  SizedBox(
                    width: 10,
                  ),
                  Text(VM.toString()),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    setState(() {
                      VM += 1;
                    });
                  }, child: Icon(Icons.add)),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    if (!VM_L && !VM_S) {
                      showDialog(context: context, builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("請選擇炒米粉的種類"),
                          actions: [
                            TextButton(onPressed: () {
                              Navigator.of(context).pop();
                            }, child: Text("OK"))
                          ],
                        );
                      });
                    } else {
                      if (VM != 0) {
                        if (VM_L) order.vermicelliL += VM;
                        if (VM_S) order.vermicelliS += VM;
                        reloadSelect();
                        setState(() {});
                      }
                    }
                  }, child: Text("Add"))
                ],
              )
            ],
          ),
        ),
      ),
      Card.outlined(
          child: Container(
              padding: EdgeInsets.all(8.0),
              child: Column(
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            color: Colors.pinkAccent,
                            child: Text("粉漿蛋餅"),
                          )
                        ]
                    ),
                    Row(
                      children: [
                        OutlinedButton(onPressed: () {
                          setState(() {
                            ECC = !ECC;
                          });
                        },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                                ECC ? Colors.blue : Colors.white),
                            foregroundColor: MaterialStateProperty.all(
                                ECC ? Colors.white : Colors.black),
                          ),
                          child: Text("加玉米"),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        OutlinedButton(onPressed: () {
                          if (EC >= 1) {
                            setState(() {
                              EC -= 1;
                            });
                          }
                        }, child: Icon(Icons.minimize_outlined)),
                        SizedBox(
                          width: 10,
                        ),
                        Text(EC.toString()),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          setState(() {
                            EC += 1;
                          });
                        }, child: Icon(Icons.add)),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          if (EC != 0) {
                            if (!ECC) order.eggCake += EC;
                            if (ECC)  order.eggCakeC += EC;
                            reloadSelect();
                            setState(() {});
                          }
                        }, child: Text("Add"))
                      ],
                    ),
                  ]
              )
          )
      ),
    ];
  }

  List<Card> Sets() {
    return [
      Card.outlined(
        child: Container(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                        color: Colors.pinkAccent,
                        child: Text("蓋聚物之夭美")
                    )
                  ]
              ),
              Text("豆花"),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    setState(() {
                      DH_suger = !DH_suger;
                    });
                    if (DH_less_suger_soy) {
                      setState(() {
                        DH_less_suger_soy = !DH_less_suger_soy;
                      });
                    }
                    if (DH_no_suger_soy) {
                      setState(() {
                        DH_no_suger_soy = !DH_no_suger_soy;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_suger ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_suger ? Colors.white : Colors.black),
                    ),
                    child: Text("糖水"),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    setState(() {
                      DH_less_suger_soy = !DH_less_suger_soy;
                    });
                    if (DH_suger) {
                      setState(() {
                        DH_suger = !DH_suger;
                      });
                    }
                    if (DH_no_suger_soy) {
                      setState(() {
                        DH_no_suger_soy = !DH_no_suger_soy;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_less_suger_soy ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_less_suger_soy ? Colors.white : Colors.black),
                    ),
                    child: Text("微糖豆漿"),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    setState(() {
                      DH_no_suger_soy = !DH_no_suger_soy;
                    });
                    if (DH_suger) {
                      setState(() {
                        DH_suger = !DH_suger;
                      });
                    }
                    if (DH_less_suger_soy) {
                      setState(() {
                        DH_less_suger_soy = !DH_less_suger_soy;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_no_suger_soy ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_no_suger_soy ? Colors.white : Colors.black),
                    ),
                    child: Text("無糖豆漿"),
                  ),
                ],
              ),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    if (DH_redBean == 1) {
                      setState(() {
                        DH_redBean = 0;
                      });
                    } else {
                      setState(() {
                        DH_redBean = 1;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_redBean == 1 ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_redBean == 1? Colors.white : Colors.black),
                    ),
                    child: Text("紅豆"),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    if (DH_Bubbles == 1) {
                      setState(() {
                        DH_Bubbles = 0;
                      });
                    } else {
                      setState(() {
                        DH_Bubbles = 1;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_Bubbles == 1 ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_Bubbles == 1 ? Colors.white : Colors.black),
                    ),
                    child: Text("珍珠"),
                  ),
                ],
              ),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    if (DH_yiRen == 1) {
                      DH_yiRen = 0;
                    } else {
                      DH_yiRen = 1;
                    };
                    setState(() {});
                  },style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        DH_yiRen == 1 ? Colors.blue : Colors.white),
                    foregroundColor: MaterialStateProperty.all(
                        DH_yiRen == 1 ? Colors.white : Colors.black),
                  ), child: Text("大薏仁")),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    if (DH_yiRen_S == 1) {
                      setState(() {
                        DH_yiRen_S = 0;
                      });
                    } else {
                      setState(() {
                        DH_yiRen_S = 1;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_yiRen_S == 1 ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_yiRen_S == 1 ? Colors.white : Colors.black),
                    ),
                    child: Text("小薏仁"),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                ],
              ),
              Text("飲料"),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    setState(() {
                      BTE = !BTE;
                      if (DGE) {
                        DGE = !DGE;
                      }
                    });
                  },style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        BTE ? Colors.blue : Colors.white),
                    foregroundColor: MaterialStateProperty.all(
                        BTE ? Colors.white : Colors.black),
                  ), child: Text("紅茶")),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    setState(() {
                      DGE = !DGE;
                      if (BTE) {
                        BTE = !BTE;
                      }
                    });
                  },style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        DGE ? Colors.blue : Colors.white),
                    foregroundColor: MaterialStateProperty.all(
                        DGE ? Colors.white : Colors.black),
                  ), child: Text("冬瓜茶")),
                ],
              ),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    setState(() {
                      yeaGuoE = !yeaGuoE;
                    });
                  },style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        yeaGuoE ? Colors.blue : Colors.white),
                    foregroundColor: MaterialStateProperty.all(
                        yeaGuoE ? Colors.white : Colors.black),
                  ),child: Text("加耶果"))
                ],
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(onPressed: () {
                      if (Set_1 >= 1) {
                        setState(() {
                          Set_1 -= 1;
                        });
                      }
                    }, child: Icon(Icons.minimize_outlined)),
                    SizedBox(
                      width: 10,
                    ),
                    Text(Set_1.toString()),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      setState(() {
                        Set_1 += 1;
                      });
                    }, child: Icon(Icons.add)),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      if (Set_1 != 0) {
                        if ((DH_suger || DH_less_suger_soy || DH_no_suger_soy) != false) {
                          if ((DH_yiRen + DH_yiRen_S + DH_redBean + DH_Bubbles) != 0 && (DH_yiRen + DH_yiRen_S + DH_redBean + DH_Bubbles) %3  == 0) {
                            if (BTE || DGE) {
                              if(DH_suger) {
                                switch((DH_yiRen,DH_yiRen_S,DH_redBean,DH_Bubbles)) {
                                  case(1,1,1,0): order.dh1YYsR += Set_1;
                                  case(1,1,0,1): order.dh1YYsB += Set_1;
                                  case(1,0,1,1): order.dh1YRB  += Set_1;
                                  case(0,1,1,1): order.dh1YsRB += Set_1;
                                }
                              }
                              if(DH_less_suger_soy) {
                                switch((DH_yiRen,DH_yiRen_S,DH_redBean,DH_Bubbles)) {
                                  case(1,1,1,0): order.dh2YYsR += Set_1;
                                  case(1,1,0,1): order.dh2YYsB += Set_1;
                                  case(1,0,1,1): order.dh2YRB  += Set_1;
                                  case(0,1,1,1): order.dh2YsRB += Set_1;
                                }
                              }
                              if(DH_no_suger_soy) {
                                switch((DH_yiRen,DH_yiRen_S,DH_redBean,DH_Bubbles)) {
                                  case(1,1,1,0): order.dh3YYsR += Set_1;
                                  case(1,1,0,1): order.dh3YYsB += Set_1;
                                  case(1,0,1,1): order.dh3YRB  += Set_1;
                                  case(0,1,1,1): order.dh3YsRB += Set_1;
                                }
                              }
                              if(BTE) {
                                if (yeaGuoE) {
                                  order.blackTeaYeaGuo += Set_1;
                                } else {
                                  order.blackTea       += Set_1;
                                }
                              }
                              if(DGE) {
                                if (yeaGuoE) {
                                  order.dongGuaTeaYeaGuo += Set_1;
                                } else {
                                  order.dongGuaTea       += Set_1;
                                }
                              }
                              order.set1 += Set_1;
                              reloadSelect();
                              setState(() {});
                            } else {
                              showDialog(context: context, builder: (context) {
                                return AlertDialog(
                                  title: Text("請選擇飲料"),
                                  actions: [
                                    TextButton(onPressed: () {
                                      Navigator.pop(context);
                                    }, child: Text("Ok"))
                                  ],
                                );
                              });
                            }
                          } else {
                            showDialog(context: context, builder: (context) {
                              return AlertDialog(
                                title: Text("請選擇豆花的料"),
                                actions: [
                                  TextButton(onPressed: () {
                                    Navigator.pop(context);
                                  }, child: Text("Ok"))
                                ],
                              );
                            });
                          }
                        } else {
                          showDialog(context: context, builder: (context) {
                            return AlertDialog(
                              title: Text("請選擇豆花的湯底"),
                              actions: [
                                TextButton(onPressed: () {
                                  Navigator.pop(context);
                                }, child: Text("Ok"))
                              ],
                            );
                          });
                        }
                      }
                    }, child: Text("Add"))
                  ]
              )
            ],
          ),
        ),
      ),
      Card.outlined(
        child: Container(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                        color: Colors.pinkAccent,
                        child: Text("鐘鼓饌玉不足貴")
                    )
                  ]
              ),
              Text("米粉"),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    setState(() {
                      VM_L = !VM_L;
                      if (VM_S) {
                        VM_S = !VM_S;
                      }
                    });
                  },style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        VM_L ? Colors.blue : Colors.white),
                    foregroundColor: MaterialStateProperty.all(
                        VM_L ? Colors.white : Colors.black),
                  ),child: Text("葷")),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    setState(() {
                      VM_S = !VM_S;
                      if (VM_L) {
                        VM_L = !VM_L;
                      }
                    });
                  },style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        VM_S ? Colors.blue : Colors.white),
                    foregroundColor: MaterialStateProperty.all(
                        VM_S ? Colors.white : Colors.black),
                  ), child: Text("素")),
                ],
              ),
              Text("豆花"),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    setState(() {
                      DH_suger = !DH_suger;
                    });
                    if (DH_less_suger_soy) {
                      setState(() {
                        DH_less_suger_soy = !DH_less_suger_soy;
                      });
                    }
                    if (DH_no_suger_soy) {
                      setState(() {
                        DH_no_suger_soy = !DH_no_suger_soy;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_suger ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_suger ? Colors.white : Colors.black),
                    ),
                    child: Text("糖水"),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    setState(() {
                      DH_less_suger_soy = !DH_less_suger_soy;
                    });
                    if (DH_suger) {
                      setState(() {
                        DH_suger = !DH_suger;
                      });
                    }
                    if (DH_no_suger_soy) {
                      setState(() {
                        DH_no_suger_soy = !DH_no_suger_soy;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_less_suger_soy ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_less_suger_soy ? Colors.white : Colors.black),
                    ),
                    child: Text("微糖豆漿"),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    setState(() {
                      DH_no_suger_soy = !DH_no_suger_soy;
                    });
                    if (DH_suger) {
                      setState(() {
                        DH_suger = !DH_suger;
                      });
                    }
                    if (DH_less_suger_soy) {
                      setState(() {
                        DH_less_suger_soy = !DH_less_suger_soy;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_no_suger_soy ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_no_suger_soy ? Colors.white : Colors.black),
                    ),
                    child: Text("無糖豆漿"),
                  ),
                ],
              ),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    if (DH_redBean == 1) {
                      setState(() {
                        DH_redBean = 0;
                      });
                    } else {
                      setState(() {
                        DH_redBean = 1;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_redBean == 1 ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_redBean == 1? Colors.white : Colors.black),
                    ),
                    child: Text("紅豆"),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    if (DH_Bubbles == 1) {
                      setState(() {
                        DH_Bubbles = 0;
                      });
                    } else {
                      setState(() {
                        DH_Bubbles = 1;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_Bubbles == 1 ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_Bubbles == 1 ? Colors.white : Colors.black),
                    ),
                    child: Text("珍珠"),
                  ),
                ],
              ),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    if (DH_yiRen == 1) {
                      DH_yiRen = 0;
                    } else {
                      DH_yiRen = 1;
                    };
                    setState(() {});
                  },style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        DH_yiRen == 1 ? Colors.blue : Colors.white),
                    foregroundColor: MaterialStateProperty.all(
                        DH_yiRen == 1 ? Colors.white : Colors.black),
                  ), child: Text("大薏仁")),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    if (DH_yiRen_S == 1) {
                      setState(() {
                        DH_yiRen_S = 0;
                      });
                    } else {
                      setState(() {
                        DH_yiRen_S = 1;
                      });
                    }
                  },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                          DH_yiRen_S == 1 ? Colors.blue : Colors.white),
                      foregroundColor: MaterialStateProperty.all(
                          DH_yiRen_S == 1 ? Colors.white : Colors.black),
                    ),
                    child: Text("小薏仁"),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                ],
              ),
              Text("飲料"),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    setState(() {
                      BTE = !BTE;
                      if (DGE) {
                        DGE = !DGE;
                      }
                    });
                  },style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        BTE ? Colors.blue : Colors.white),
                    foregroundColor: MaterialStateProperty.all(
                        BTE ? Colors.white : Colors.black),
                  ), child: Text("紅茶")),
                  SizedBox(
                    width: 10,
                  ),
                  OutlinedButton(onPressed: () {
                    setState(() {
                      DGE = !DGE;
                      if (BTE) {
                        BTE = !BTE;
                      }
                    });
                  },style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        DGE ? Colors.blue : Colors.white),
                    foregroundColor: MaterialStateProperty.all(
                        DGE ? Colors.white : Colors.black),
                  ), child: Text("冬瓜茶")),
                ],
              ),
              Row(
                children: [
                  OutlinedButton(onPressed: () {
                    setState(() {
                      yeaGuoE = !yeaGuoE;
                    });
                  },style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                        yeaGuoE ? Colors.blue : Colors.white),
                    foregroundColor: MaterialStateProperty.all(
                        yeaGuoE ? Colors.white : Colors.black),
                  ),child: Text("加耶果"))
                ],
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(onPressed: () {
                      if (Set_2 >= 1) {
                        setState(() {
                          Set_2 -= 1;
                        });
                      }
                    }, child: Icon(Icons.minimize_outlined)),
                    SizedBox(
                      width: 10,
                    ),
                    Text(Set_2.toString()),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      setState(() {
                        Set_2 += 1;
                      });
                    }, child: Icon(Icons.add)),
                    SizedBox(
                      width: 10,
                    ),
                    OutlinedButton(onPressed: () {
                      if (Set_2 != 0) {
                        if (VM_L || VM_S) {
                          if ((DH_suger || DH_less_suger_soy || DH_no_suger_soy) != false) {
                            if ((DH_yiRen + DH_yiRen_S + DH_redBean + DH_Bubbles) != 0 && (DH_yiRen + DH_yiRen_S + DH_redBean + DH_Bubbles) %3  == 0) {
                              if (BTE || DGE) {
                                if(VM_L) {order.vermicelliL += Set_2;}
                                if(VM_S) {order.vermicelliS += Set_2;}
                                if(DH_suger) {
                                  switch((DH_yiRen,DH_yiRen_S,DH_redBean,DH_Bubbles)) {
                                    case(1,1,1,0): order.dh1YYsR += Set_2;
                                    case(1,1,0,1): order.dh1YYsB += Set_2;
                                    case(1,0,1,1): order.dh1YRB  += Set_2;
                                    case(0,1,1,1): order.dh1YsRB += Set_2;
                                  }
                                }
                                if(DH_less_suger_soy) {
                                  switch((DH_yiRen,DH_yiRen_S,DH_redBean,DH_Bubbles)) {
                                    case(1,1,1,0): order.dh2YYsR += Set_2;
                                    case(1,1,0,1): order.dh2YYsB += Set_2;
                                    case(1,0,1,1): order.dh2YRB  += Set_2;
                                    case(0,1,1,1): order.dh2YsRB += Set_2;
                                  }
                                }
                                if(DH_no_suger_soy) {
                                  switch((DH_yiRen,DH_yiRen_S,DH_redBean,DH_Bubbles)) {
                                    case(1,1,1,0): order.dh3YYsR += Set_2;
                                    case(1,1,0,1): order.dh3YYsB += Set_2;
                                    case(1,0,1,1): order.dh3YRB  += Set_2;
                                    case(0,1,1,1): order.dh3YsRB += Set_2;
                                  }
                                }
                                if(BTE) {
                                  if (yeaGuoE) {
                                    order.blackTeaYeaGuo += Set_2;
                                  } else {
                                    order.blackTea       += Set_2;
                                  }
                                }
                                if(DGE) {
                                  if (yeaGuoE) {
                                    order.dongGuaTeaYeaGuo += Set_2;
                                  } else {
                                    order.dongGuaTea       += Set_2;
                                  }
                                }
                                order.set2 += Set_2;
                                reloadSelect();
                                setState(() {});
                              } else {
                                showDialog(context: context, builder: (context) {
                                  return AlertDialog(
                                    title: Text("請選擇飲料"),
                                    actions: [
                                      TextButton(onPressed: () {
                                        Navigator.pop(context);
                                      }, child: Text("Ok"))
                                    ],
                                  );
                                });
                              }
                            } else {
                              showDialog(context: context, builder: (context) {
                                return AlertDialog(
                                  title: Text("請選擇豆花的料"),
                                  actions: [
                                    TextButton(onPressed: () {
                                      Navigator.pop(context);
                                    }, child: Text("Ok"))
                                  ],
                                );
                              });
                            }
                          } else {
                            showDialog(context: context, builder: (context) {
                              return AlertDialog(
                                title: Text("請選擇豆花的湯底"),
                                actions: [
                                  TextButton(onPressed: () {
                                    Navigator.pop(context);
                                  }, child: Text("Ok"))
                                ],
                              );
                            });
                          }
                        } else {
                          showDialog(context: context, builder: (context) {
                            return AlertDialog(
                              title: Text("請選擇米粉的種類"),
                              actions: [
                                TextButton(onPressed: () {
                                  Navigator.pop(context);
                                }, child: Text("Ok"))
                              ],
                            );
                          });
                        }
                      }
                    }, child: Text("Add"))
                  ]
              )
            ],
          ),
        ),
      ),
      Card.outlined(
        child: Container(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      color: Colors.pinkAccent,
                      child: Text("共飲長江水")
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 80,
                    child: Text("紅茶"),
                  ),
                  Container(
                    child: Row(
                      children: [
                        OutlinedButton(onPressed: () {
                          setState(() {
                            if (BT >= 1) {
                              BT -= 1;
                            }
                          });
                        }, child: Icon(Icons.minimize)),
                        SizedBox(
                          width: 10,
                        ),
                        Text(BT.toString()),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          setState(() {
                            BT += 1;
                          });
                        }, child: Icon(Icons.add)),
                      ],
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 80,
                    child: Text("紅茶加椰果"),
                  ),
                  Container(
                    child: Row(
                      children: [
                        OutlinedButton(onPressed: () {
                          setState(() {
                            if (BT_YeaGuo >= 1) {
                              BT_YeaGuo -= 1;
                            }
                          });
                        }, child: Icon(Icons.minimize)),
                        SizedBox(
                          width: 10,
                        ),
                        Text(BT_YeaGuo.toString()),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          setState(() {
                            BT_YeaGuo += 1;
                          });
                        }, child: Icon(Icons.add)),
                      ],
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 80,
                    child: Text("冬瓜茶"),
                  ),
                  Container(
                    child: Row(
                      children: [
                        OutlinedButton(onPressed: () {
                          setState(() {
                            if (DG >= 1) {
                              DG -= 1;
                            }
                          });
                        }, child: Icon(Icons.minimize)),
                        SizedBox(
                          width: 10,
                        ),
                        Text(DG.toString()),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          setState(() {
                            DG += 1;
                          });
                        }, child: Icon(Icons.add)),
                      ],
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 80,
                    child: Text("冬瓜茶加椰果"),
                  ),
                  Container(
                    child: Row(
                      children: [
                        OutlinedButton(onPressed: () {
                          setState(() {
                            if (DG_YeaGuo >= 1) {
                              DG_YeaGuo -= 1;
                            }
                          });
                        }, child: Icon(Icons.minimize)),
                        SizedBox(
                          width: 10,
                        ),
                        Text(DG_YeaGuo.toString()),
                        SizedBox(
                          width: 10,
                        ),
                        OutlinedButton(onPressed: () {
                          setState(() {
                            DG_YeaGuo += 1;
                          });
                        }, child: Icon(Icons.add)),
                      ],
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton(onPressed: () {
                    if (((BT + BT_YeaGuo + DG + DG_YeaGuo) % 3 == 0) && ((BT + BT_YeaGuo + DG + DG_YeaGuo) != 0) ) {
                      order.blackTea += BT;
                      order.blackTeaYeaGuo += BT_YeaGuo;
                      order.dongGuaTea += DG;
                      order.dongGuaTeaYeaGuo += DG_YeaGuo;
                      order.set3 += (BT + BT_YeaGuo + DG + DG_YeaGuo) ~/ 3;
                      reloadSelect();
                      setState(() {});
                    } else {
                      showDialog(context: context, builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("數量錯誤！(三的倍數)"),
                          actions: [
                            TextButton(onPressed: () {
                              Navigator.of(context).pop();
                            }, child: Text("OK"))
                          ],
                        );
                      });
                    }
                  }, child: Text("Add"))
                ],
              )
            ],
          ),
        ),
      )
    ];
  }

  void reloadSelect(){
    BT_yeaGuo = false;
    BTE = false;
    DG_yeaGuo = false;
    DGE = false;
    DH_suger = false;
    DH_less_suger_soy = false;
    DH_no_suger_soy = false;
    DH_redBean = 0;
    DH_yiRen_S = 0;
    DH_yiRen =0;
    DH_Bubbles = 0;
    VM_L = false;
    VM_S = false;
    yeaGuoE = false;
    ECC = false;
    DH = 0;
    BT = 0;
    BTI = 0;
    DG = 0;
    VM = 0;
    EC = 0;
    SC = 0;
    Set_1 = 0;
    Set_2 = 0;
    Set_3 = 0;
    BT_YeaGuo = 0;
    DG_YeaGuo = 0;
    coffeeL = false;
    coffeeS = false;
    coffee = 0;
  }
}

class Order {
  late int idCommon;
  late bool checked;
  late int blackTea;
  late int blackTeaYeaGuo;
  late int dongGuaTea;
  late int dongGuaTeaYeaGuo;
  late int blackTeaIce;
  late int coffeeIceL;
  late int coffeeIceS;
  late int lemonBlackTea;
  late int lemonBlackTeaYeaGuo;

  late int dh1YYsR;
  late int dh2YYsR;
  late int dh3YYsR;

  late int dh1YYsB;
  late int dh2YYsB;
  late int dh3YYsB;

  late int dh1YRB;
  late int dh2YRB;
  late int dh3YRB;

  late int dh1YsRB;
  late int dh2YsRB;
  late int dh3YsRB;

  late int vermicelliL;
  late int vermicelliS;
  late int eggCake;
  late int eggCakeC;
  late int set1;
  late int set2;
  late int set3;

  Order({
    this.idCommon = 0,
    this.checked = true,
    this.blackTea = 0,
    this.blackTeaYeaGuo = 0,
    this.dongGuaTea = 0,
    this.dongGuaTeaYeaGuo = 0,
    this.blackTeaIce = 0,
    this.coffeeIceL = 0,
    this.coffeeIceS = 0,
    this.dh1YYsR = 0,
    this.dh2YYsR = 0,
    this.dh3YYsR = 0,
    this.dh1YYsB = 0,
    this.dh2YYsB = 0,
    this.dh3YYsB = 0,
    this.dh1YRB = 0,
    this.dh2YRB = 0,
    this.dh3YRB = 0,
    this.dh1YsRB = 0,
    this.dh2YsRB = 0,
    this.dh3YsRB = 0,
    this.vermicelliL = 0,
    this.vermicelliS = 0,
    this.eggCake = 0,
    this.eggCakeC = 0,
    this.set1 = 0,
    this.set2 = 0,
    this.set3 = 0,
    this.lemonBlackTea = 0,
    this.lemonBlackTeaYeaGuo = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'id_common': idCommon,
      'checked': true,
      'black_tea': blackTea,
      'black_tea_yea_guo': blackTeaYeaGuo,
      'dong_gua_tea': dongGuaTea,
      'dong_gua_tea_yea_guo': dongGuaTeaYeaGuo,
      'black_tea_ice': blackTeaIce,
      'coffee_ice_l': coffeeIceL,
      'coffee_ice_s': coffeeIceS,
      'DH_1_YYsR': dh1YYsR,
      'DH_2_YYsR': dh2YYsR,
      'DH_3_YYsR': dh3YYsR,
      'DH_1_YYsB': dh1YYsB,
      'DH_2_YYsB': dh2YYsB,
      'DH_3_YYsB': dh3YYsB,
      'DH_1_YRB': dh1YRB,
      'DH_2_YRB': dh2YRB,
      'DH_3_YRB': dh3YRB,
      'DH_1_YsRB': dh1YsRB,
      'DH_2_YsRB': dh2YsRB,
      'DH_3_YsRB': dh3YsRB,
      'vermicelli_l': vermicelliL,
      'vermicelli_s': vermicelliS,
      'egg_cake': eggCake,
      'egg_cake_c': eggCakeC,
      'set_1': set1,
      'set_2': set2,
      'set_3': set3,
      'LMBT': lemonBlackTea,
      'LMBTYG': lemonBlackTeaYeaGuo,
    };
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