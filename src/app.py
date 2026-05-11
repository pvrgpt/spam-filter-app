from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()

class MessageRequest(BaseModel):
    text: str

@app.post("/check_spam")

def get_messages(data: MessageRequest):
    if "WINNER" in data.text:
        return {"result": "SPAM"}
    else:
        return {"result": "SAFE"}
