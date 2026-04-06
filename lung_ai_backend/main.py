from fastapi import FastAPI, UploadFile, File
from fastapi.middleware.cors import CORSMiddleware
import random

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.post("/scan")
async def scan(file: UploadFile = File(...)):
    stages = [
        {
            "id": 0,
            "label": "ไม่พบมะเร็ง",
            "confidence_range": (90, 99)
        },
        {
            "id": 1,
            "label": "ระยะที่ 1 : ความเสี่ยงต่ำ",
            "confidence_range": (70, 85)
        },
        {
            "id": 2,
            "label": "ระยะที่ 2 : ความเสี่ยงปานกลาง",
            "confidence_range": (50, 69)
        },
        {
            "id": 3,
            "label": "ระยะที่ 3 : ความเสี่ยงสูง",
            "confidence_range": (30, 49)
        },
    ]

    result = random.choice(stages)

    return {
        "stage_id": result["id"],
        "stage": result["label"],
        "confidence": random.randint(*result["confidence_range"])
    }
