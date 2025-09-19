from flask import Flask, render_template, request, jsonify
from datetime import datetime

import subprocess
import csv

app = Flask(__name__)

SERVICE_CSV = 'services-non-debian.csv'

def run_detect_script():
    subprocess.run(['./detect-services-non-debian.sh'], check=True)

def get_services():
    services = []
    with open(SERVICE_CSV, newline='') as csvfile:
        reader = csv.DictReader(csvfile)
        for row in reader:
            services.append(row['ServiceName'])
    return services

def service_status(service_name):
    try:
        result = subprocess.run(['systemctl', 'is-active', service_name], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        return result.stdout.strip() == 'active'
    except Exception:
        return False

def control_service(service_name, action):
    try:
        subprocess.run(['sudo', 'systemctl', action, service_name], check=True)
        return True
    except subprocess.CalledProcessError:
        return False

@app.route('/')
def index():
    run_detect_script()
    services = get_services()
    statuses = {svc: service_status(svc) for svc in services}
    return render_template('services.html', services=statuses, now=datetime.now())

@app.route('/service/<name>/<action>', methods=['POST'])
def service_action(name, action):
    if action not in ['start', 'stop']:
        return jsonify({'success': False, 'message': 'Action non autorisée'}), 400
    success = control_service(name, action)
    return jsonify({'success': success})

@app.route('/analyze', methods=['POST'])
def analyze_services():
    try:
        result = subprocess.run(['./analyze-services.sh'], capture_output=True, text=True, check=True)
        return jsonify({'success': True, 'output': result.stdout})
    except subprocess.CalledProcessError as e:
        return jsonify({'success': False, 'output': e.stderr})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
