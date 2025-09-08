from flask import Flask
from flask import request
from flask import render_template_string

app = Flask(__name__)

@app.route('/')
def index():
    name = request.args.get('name')
    hello = f'''
        Hello {name}
'''
    return render_template_string(hello)

if __name__ == '__main__':
    app.run()