FROM python:3.9-slim
COPY requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt
RUN rm requirements.txt
COPY app/ app/
WORKDIR /app
ENTRYPOINT ["python3", "src/main.py"]
EXPOSE 5000
