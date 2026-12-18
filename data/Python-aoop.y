ibrahim adam
	
22:21 (0 minutes ago)
	
	
to me
from flask import Flask, jsonify
from flask_cors import CORS
from datetime import datetime
from zoneinfo import ZoneInfo

app = Flask(__name__)
CORS(app)

@app.route("/")
def home():
    return "Smart Clock API is running!"

@app.route("/api/data")
def get_data():
    now = datetime.now(ZoneInfo("Europe/Berlin"))

    data = {
        "project": "Smart Digital Clock",
        "city": "Hannover",
        "country": "Germany",
        "timezone": "Europe/Berlin",
        "time": now.strftime("%H:%M:%S"),
        "date": now.strftime("%d.%m.%Y"),
        "day": now.strftime("%A"),
        "status": "Online"
    }

    return jsonify(data)

if __name__ == "__main__":
    app.run()
