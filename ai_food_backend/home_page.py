import mysql.connector 


def get_db_connection():
    conn = mysql.connector.connect(
        host = "localhost",
        user = 'root',
        password = "FreshBoy_1446",
        database = "ai_food"
    )
    db = conn.cursor(dictionary=True)
    try:
        yield db
    finally:
        db.close()
        conn.close()

def reached_target(
    db,
    user_id: int,
    consumed_calories: int,
    target_calories: int
) -> bool:

    db.execute(
        "SELECT id FROM user_tracking_health WHERE id = %s",
        (user_id,)
    )
    user = db.fetchone()

    if not user:
        raise ValueError("User not found")

    return consumed_calories >= target_calories

# CalendarRow
