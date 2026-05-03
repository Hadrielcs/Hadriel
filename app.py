import base64
import time
from flask import Flask, render_template, request, jsonify

# Look in the current folder for index.html
app = Flask(__name__, template_folder='.')

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/save_photo', methods=['POST'])
def save_photo():
    try:
        data = request.json.get('image')
        header, encoded = data.split(",", 1)
        img_data = base64.b64decode(encoded)
        
        # Saves directly in the current directory
        filename = f"audit_{int(time.time() * 1000)}.png"
        with open(filename, "wb") as f:
            f.write(img_data)
        return jsonify({"status": "ok"})
    except:
        return jsonify({"status": "error"}), 500

if __name__ == '__main__':
    app.run(host='127.0.0.1', port=8000)
