from home_page import reached_target, get_db_connection
from fastapi import FastAPI, Depends

app = FastAPI()

@app.post("/user/home")
def user_home_reached_target(
              user_id: int, consumed_calories: int, 
              target_calories: int,
              db = Depends(get_db_connection)):
    try:
        result = reached_target(db, user_id, consumed_calories, target_calories)
        return {"reached_target": result}
    except ValueError as e:
        return {"error": str(e)}

