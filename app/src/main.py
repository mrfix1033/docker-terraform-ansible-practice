import os
from flask import Flask, request, render_template_string

app = Flask(__name__)
port = os.getenv("port")


@app.route("/")
def index():
    return f"Hello, DevOps! :) port={port}"


app.run(host="0.0.0.0", port=port)
