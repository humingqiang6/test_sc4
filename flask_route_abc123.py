from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """A route that returns JSON data"""
    sample_data = {
        'message': 'Hello, World!',
        'status': 'success',
        'data': {
            'id': 1,
            'name': 'Sample Item',
            'value': 42,
            'items': ['item1', 'item2', 'item3']
        }
    }
    return jsonify(sample_data)

if __name__ == '__main__':
    app.run(debug=True)