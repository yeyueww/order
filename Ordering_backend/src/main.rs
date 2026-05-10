use std::env;
use actix_web::{get, web, App, HttpServer, Responder, post, HttpResponse};
use dotenvy::dotenv;
use serde_json::json;
use sqlx::PgPool;
use sqlx::postgres::PgPoolOptions;

struct AppState {
    pool: PgPool,
}

#[derive(serde::Serialize)]
struct AppError {
    message: String,
}

#[derive(serde::Serialize, sqlx::FromRow)]
struct Orders {
    id: i32,
    id_common: i32,
    complete: bool,
    checked: bool,
    has_take_away: bool,
    hash: String,
    // 饮料
    black_tea: i32,                   // 紅茶
    black_tea_yea_guo: i32,           // 紅茶加椰果
    dong_gua_tea: i32,                // 冬瓜茶
    dong_gua_tea_yea_guo: i32,        // 冬瓜茶加椰果
    black_tea_ice: i32,               // 紅茶冰
    coffee_ice_l: i32,
    coffee_ice_s:i32,

    // 豆花
    // Y - 大薏仁
    // y - 小薏仁
    // R - 紅豆
    // B - 珍珠

    // 1 - 糖水
    // 2 - 微糖豆漿
    // 3 - 無糖豆漿
    // 4 - 氣水

    #[sqlx(rename = "dh_1_yysr")]
    DH_1_YYsR: i32,
    #[sqlx(rename = "dh_2_yysr")]
    DH_2_YYsR: i32,
    #[sqlx(rename = "dh_3_yysr")]
    DH_3_YYsR: i32,

    #[sqlx(rename = "dh_1_yysb")]
    DH_1_YYsB: i32,
    #[sqlx(rename = "dh_2_yysb")]
    DH_2_YYsB: i32,
    #[sqlx(rename = "dh_3_yysb")]
    DH_3_YYsB: i32,

    #[sqlx(rename = "dh_1_yrb")]
    DH_1_YRB: i32,
    #[sqlx(rename = "dh_2_yrb")]
    DH_2_YRB: i32,
    #[sqlx(rename = "dh_3_yrb")]
    DH_3_YRB: i32,

    #[sqlx(rename = "dh_1_ysrb")]
    DH_1_YsRB: i32,
    #[sqlx(rename = "dh_2_ysrb")]
    DH_2_YsRB: i32,
    #[sqlx(rename = "dh_3_ysrb")]
    DH_3_YsRB: i32,

    #[sqlx(rename = "lmbt")]
    LMBT: i32,
    #[sqlx(rename = "lmbtyg")]
    LMBTYG: i32,
    
    // 米粉
    vermicelli_l: i32,                // 炒米粉大份
    vermicelli_s: i32,                // 炒米粉小份

    // 蛋餅
    egg_cake: i32,                    // 粉漿蛋餅
    egg_cake_c: i32,

    //蓋聚物之夭美 (豆花&(紅茶|冬瓜茶))
    set_1:i32,

    //鐘鼓饌玉不足貴 (米粉+豆花+紅茶/冬瓜茶)
    set_2:i32,

    //共飲長江水 (紅茶/冬瓜茶 任選 共四杯)
    set_3:i32,
}

#[derive(serde::Deserialize, sqlx::FromRow, Default)]
struct NewOrder {
    // 饮料
    id_common: Option<i32>,
    checked: Option<bool>,
    black_tea: Option<i32>,                   // 紅茶
    black_tea_yea_guo: Option<i32>,           // 紅茶加椰果
    dong_gua_tea: Option<i32>,                // 冬瓜茶
    dong_gua_tea_yea_guo: Option<i32>,        // 冬瓜茶加椰果
    black_tea_ice: Option<i32>,               // 紅茶冰
    coffee_ice_l: Option<i32>,
    coffee_ice_s: Option<i32>,
    LMBT: Option<i32>,
    LMBTYG: Option<i32>,

    // 豆花
    // Y - 大薏仁
    // y - 小薏仁
    // R - 紅豆
    // B - 珍珠

    // 1 - 糖水
    // 2 - 微糖豆漿
    // 3 - 無糖豆漿

    #[sqlx(rename = "dh_1_yysr")]
    DH_1_YYsR: Option<i32>,
    #[sqlx(rename = "dh_2_yysr")]
    DH_2_YYsR: Option<i32>,
    #[sqlx(rename = "dh_3_yysr")]
    DH_3_YYsR: Option<i32>,

    #[sqlx(rename = "dh_1_yysb")]
    DH_1_YYsB: Option<i32>,
    #[sqlx(rename = "dh_2_yysb")]
    DH_2_YYsB: Option<i32>,
    #[sqlx(rename = "dh_3_yysb")]
    DH_3_YYsB: Option<i32>,

    #[sqlx(rename = "dh_1_yrb")]
    DH_1_YRB: Option<i32>,
    #[sqlx(rename = "dh_2_yrb")]
    DH_2_YRB: Option<i32>,
    #[sqlx(rename = "dh_3_yrb")]
    DH_3_YRB: Option<i32>,

    #[sqlx(rename = "dh_1_ysrb")]
    DH_1_YsRB: Option<i32>,
    #[sqlx(rename = "dh_2_ysrb")]
    DH_2_YsRB: Option<i32>,
    #[sqlx(rename = "dh_3_ysrb")]
    DH_3_YsRB: Option<i32>,

    // 米粉
    vermicelli_l: Option<i32>,                // 炒米粉大份
    vermicelli_s: Option<i32>,                // 炒米粉小份

    // 蛋餅
    egg_cake: Option<i32>,                    // 粉漿蛋餅
    egg_cake_c: Option<i32>,

    //蓋聚物之夭美 (豆花&(紅茶|冬瓜茶))
    set_1:Option<i32>,

    //鐘鼓饌玉不足貴 (米粉+豆花+紅茶/冬瓜茶)
    set_2:Option<i32>,

    //共飲長江水 (紅茶/冬瓜茶 任選 共四杯)
    set_3:Option<i32>,
}

#[derive(serde::Deserialize)]
struct CompleteOrder {
    id: i32,
    auth: String,
}

#[derive(serde::Deserialize)]
struct TakeAwayOrder {
    id: i32,
    auth: String,
}

#[derive(serde::Serialize, sqlx::FromRow)]
struct OrderId {
    id: i32,
    id_common: i32,
}

#[get("/orders_can_take_away_id")]
async fn orders_can_take_away_id(data: web::Data<AppState>) -> impl Responder {
    match sqlx::query_as::<_,OrderId>("SELECT id,id_common FROM orders WHERE complete = true and has_take_away = false order by id asc ")
        .fetch_all(&data.pool)
        .await
    {
        Ok(res) => {
            HttpResponse::Ok().json(res)
        }
        Err(e) => {
            HttpResponse::InternalServerError().json(AppError {
                message: "Internal server error".to_string(),
            })
        }
    }
}

#[get("/orders_cant_take_away_id")]
async fn orders_cant_take_away_id(data: web::Data<AppState>) -> impl Responder {
    match sqlx::query_as::<_,OrderId>("SELECT id,id_common FROM orders WHERE complete = false order by id asc ")
        .fetch_all(&data.pool)
        .await
    {
        Ok(res) => {
            HttpResponse::Ok().json(res)
        }
        Err(e) => {
            HttpResponse::InternalServerError().json(AppError {
                message: "Internal server error".to_string(),
            })
        }
    }
}

//未做好餐點
#[get("/orders")]
async fn get_orders(data: web::Data<AppState>) -> impl Responder {
    match sqlx::query_as::<_, Orders>("select * from orders WHERE complete = false and checked = true order by id asc")
        .fetch_all(&data.pool)
        .await
    {
        Ok(res) => {
            HttpResponse::Ok().json(res)
        }
        Err(err) => {
            HttpResponse::InternalServerError().json(AppError {
                message: format!("Failed to fetch orders: {}", err),
            })
        }
    }
}

//做好的餐點
#[get("/orders_has_completed")]
async fn get_orders_has_completed(data: web::Data<AppState>) -> impl Responder {
    match sqlx::query_as::<_, Orders>("select * from orders WHERE complete = true and has_take_away = false order by id asc ")
        .fetch_all(&data.pool)
        .await
    {
        Ok(orders) => {
            HttpResponse::Ok().json(orders)
        }
        Err(err) => {
            HttpResponse::InternalServerError().json(AppError {
                message: format!("Failed to fetch orders: {}", err),
            })
        }
    }
}

//已經拿走的餐點
#[get("/orders_has_take_away")]
async fn get_orders_has_take_away(data: web::Data<AppState>) -> impl Responder {
    match sqlx::query_as::<_,Orders>("select * from orders where has_take_away = true order by id asc ")
        .fetch_all(&data.pool)
        .await
    {
        Ok(orders) => {
            HttpResponse::Ok().json(orders)
        }
        Err(err) => {
            HttpResponse::InternalServerError().json(AppError {
                message: format!("Failed to fetch orders: {}", err),
            })
        }
    }
}

#[get("/orders_hasnt_checked")]
async fn get_orders_hasnt_checked(data: web::Data<AppState>) -> impl Responder {
    match sqlx::query_as::<_,Orders>("select * from orders where checked = false order by id asc ")
        .fetch_all(&data.pool)
        .await
    {
        Ok(res) => {
            HttpResponse::Ok().json(res)
        }
        Err(err) => {
            HttpResponse::InternalServerError().json(AppError {
                message: format!("Failed to fetch orders: {}", err),
            })
        }
    }
}

//新增餐點
#[post("/add_orders")]
async fn add_orders(data: web::Data<AppState>, new_order: web::Json<NewOrder>) -> impl Responder {
    match sqlx::query_scalar::<_, i32>(
         "INSERT INTO orders (
             id_common,black_tea,black_tea_yea_guo,dong_gua_tea,dong_gua_tea_yea_guo,black_tea_ice,coffee_ice_l,coffee_ice_s,
             DH_1_YYsR,DH_2_YYsR,DH_3_YYsR,DH_1_YYsB,DH_2_YYsB,DH_3_YYsB,DH_1_YsRB,DH_2_YsRB,DH_3_YsRB,DH_1_YRB,DH_2_YRB,DH_3_YRB,LMBT,LMBTYG,vermicelli_l,
             vermicelli_s,egg_cake,egg_cake_c,set_1,set_2,set_3,checked
         ) VALUES (
             $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $20, $21, $22, $23, $24, $25, $26, $27, $28, $29, $30
         ) RETURNING id"
     )
         .bind(new_order.id_common.unwrap_or(0))
         .bind(new_order.black_tea.unwrap_or(0))
         .bind(new_order.black_tea_yea_guo.unwrap_or(0))
         .bind(new_order.dong_gua_tea.unwrap_or(0))
         .bind(new_order.dong_gua_tea_yea_guo.unwrap_or(0))
         .bind(new_order.black_tea_ice.unwrap_or(0))
         .bind(new_order.coffee_ice_l.unwrap_or(0))
         .bind(new_order.coffee_ice_s.unwrap_or(0))
         .bind(new_order.DH_1_YYsR.unwrap_or(0))
         .bind(new_order.DH_2_YYsR.unwrap_or(0))
         .bind(new_order.DH_3_YYsR.unwrap_or(0))
         .bind(new_order.DH_1_YYsB.unwrap_or(0))
         .bind(new_order.DH_2_YYsB.unwrap_or(0))
         .bind(new_order.DH_3_YYsB.unwrap_or(0))
         .bind(new_order.DH_1_YsRB.unwrap_or(0))
         .bind(new_order.DH_2_YsRB.unwrap_or(0))
         .bind(new_order.DH_3_YsRB.unwrap_or(0))
         .bind(new_order.DH_1_YRB.unwrap_or(0))
         .bind(new_order.DH_2_YRB.unwrap_or(0))
         .bind(new_order.DH_3_YRB.unwrap_or(0))
         .bind(new_order.LMBT.unwrap_or(0))
         .bind(new_order.LMBTYG.unwrap_or(0))
         .bind(new_order.vermicelli_l.unwrap_or(0))
         .bind(new_order.vermicelli_s.unwrap_or(0))
         .bind(new_order.egg_cake.unwrap_or(0))
         .bind(new_order.egg_cake_c.unwrap_or(0))
         .bind(new_order.set_1.unwrap_or(0))
         .bind(new_order.set_2.unwrap_or(0))
         .bind(new_order.set_3.unwrap_or(0))
         .bind(new_order.checked.unwrap_or(false))
     .fetch_one(&data.pool)
     .await
     {
         Ok(last_id) => HttpResponse::Created().json(json!({"id": last_id})),
         Err(err) => HttpResponse::InternalServerError().json(AppError {
             message: format!("Failed to execute query: {}", err),
         }),
     }
}

//完成餐點
#[post("/complete_order")]
async fn complete_order(data: web::Data<AppState>, complete_order: web::Json<CompleteOrder>) -> impl Responder {
    if (complete_order.auth == "sdflijwenfweo;3"){
        match sqlx::query("UPDATE orders SET complete = true WHERE id = $1")
            .bind(&complete_order.id)
            .execute(&data.pool)
            .await
        {
            Ok(_)  => {
                HttpResponse::Ok().finish()
            }
            Err(err) => {
                HttpResponse::InternalServerError().json(AppError {
                    message: format!("Failed to complete orders: {}", err),
                })
            }
        }
    } else {
        HttpResponse::Forbidden().json(AppError {
            message: format!("是誰!"),
        })
    }
}

#[post("/check_order")]
async fn check_order(data: web::Data<AppState>, order_id: web::Json<TakeAwayOrder>) -> impl Responder {
    if (order_id.auth == "sdflijwenfweo;3"){
        match sqlx::query("UPDATE orders SET checked = true WHERE id = $1")
            .bind(&order_id.id)
            .execute(&data.pool)
            .await
        {
            Ok(_)  => {
                HttpResponse::Ok().finish()
            }
            Err(err) => {
                HttpResponse::InternalServerError().json(AppError {
                    message: format!("Failed to check orders: {}", err),
                })
            }
        }
    } else {
        HttpResponse::Forbidden().json(AppError {
            message: format!("是誰！")
        })
    }

}

//帶走餐點
#[post("/take_away")]
async fn take_away(data: web::Data<AppState>, take_away: web::Json<TakeAwayOrder>) -> impl Responder {
    if (take_away.auth == "sdflijwenfweo;3"){
        match sqlx::query("UPDATE orders SET has_take_away = true WHERE id = $1")
            .bind(&take_away.id)
            .execute(&data.pool)
            .await
        {
            Ok(_)  => {
                HttpResponse::Ok().finish()
            }
            Err(err) => {
                HttpResponse::InternalServerError().json(AppError {
                    message: format!("Failed to take away: {}", err),
                })
            }
        }
    } else {
        HttpResponse::Forbidden().json(AppError {
            message: format!("是誰！")
        })
    }
}

#[post("/reject_order")]
async fn reject_order(data: web::Data<AppState>, order_id: web::Json<TakeAwayOrder>) -> impl Responder {
    if (order_id.auth == "sdflijwenfweo;3") {
        match sqlx::query("DELETE FROM orders WHERE id = $1")
            .bind(&order_id.id)
            .execute(&data.pool)
            .await
        {
            Ok(_)  => {
                HttpResponse::Ok().finish()
            }
            Err(err) => {
                HttpResponse::InternalServerError().json(AppError {
                    message: format!("Failed to reject orders: {}", err),
                })
            }
        }
    } else {
        HttpResponse::Forbidden().json(AppError {
            message: format!("是誰！")
        })
    }

}

#[tokio::main]
async fn main() -> std::io::Result<()> {
    dotenv().ok();
    let db_url = env::var("DATABASE_URL").expect("DATABASE_URL must be set");
    let pool = PgPoolOptions::new()
        .max_connections(5)
        .connect(db_url.as_str())
        .await
        .expect("Failed to connect to database");

    HttpServer::new(move || {
        App::new()
            .app_data(web::Data::new(AppState {
                pool: pool.clone()
            }))
            .service(get_orders)
            .service(get_orders_has_completed)
            .service(get_orders_has_take_away)
            .service(get_orders_hasnt_checked)
            .service(add_orders)
            .service(complete_order)
            .service(take_away)
            .service(orders_can_take_away_id)
            .service(orders_cant_take_away_id)
            .service(check_order)
            .service(reject_order)
    })
        .bind("0.0.0.0:7749")?
        .run()
        .await
}
