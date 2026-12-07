import os
import datetime
import psutil
from flask import Flask, request, render_template_string

app = Flask(__name__)

# Environment se decide hoga ki Public hai ya Private
MODE = os.getenv("DEPLOY_MODE", "PRIVATE")
HYPERVISOR = os.getenv("HYPERVISOR_TYPE", "VirtualBox (Type-2)")

records = []
logs = [f"[{datetime.datetime.now().strftime('%H:%M:%S')}] App started in {MODE} mode on {HYPERVISOR}"]

HTML = """
<!DOCTYPE html>
<html>
<head><title>CloudVault - {{ mode }}</title></head>
<body style="font-family: Arial; max-width: 700px; margin: 40px auto; padding: 20px;">
    <h2>CloudVault Hybrid App — <span style="color: blue;">{{ mode }} CLOUD</span></h2>
    <p><b>Hypervisor:</b> {{ hypervisor }}</p>
    <p><b>CPU Usage:</b> {{ cpu }}% | <b>RAM Usage:</b> {{ ram }}%</p>
    <hr>
    <h3>Send Data / Test Input</h3>
    <form method="POST">
        <input type="text" name="data" placeholder="Enter message or record..." required style="padding: 8px; width: 70%;">
        <button type="submit" style="padding: 8px 15px;">Submit</button>
    </form>
    <h3>Stored Records</h3>
    <ul>{% for r in records %}<li>{{ r }}</li>{% endfor %}</ul>
    <hr>
    <h3>Live App & Script Logs</h3>
    <pre style="background: #111; color: #0f0; padding: 15px;">{% for l in logs %}{{ l }}
{% endfor %}</pre>
</body>
</html>
"""

@app.route("/", methods=["GET", "POST"])
def home():
    if request.method == "POST":
        item = request.form.get("data")
        time_now = datetime.datetime.now().strftime('%H:%M:%S')
        records.append(f"[{time_now}] {item}")
        logs.append(f"[{time_now}] Stored input: '{item}' in {MODE} cloud")
    
    return render_template_string(
        HTML,
        mode=MODE,
        hypervisor=HYPERVISOR,
        cpu=psutil.cpu_percent(interval=0.2),
        ram=psutil.virtual_memory().percent,
        records=records,
        logs=logs
    )

@app.route("/health")
def health():
    return {"status": "PASSED", "mode": MODE, "hypervisor": HYPERVISOR}, 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)