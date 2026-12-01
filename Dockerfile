FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY --chown=1000:1000 flowrescue ./flowrescue
COPY --chown=1000:1000 examples ./examples
EXPOSE 8080
USER 1000
CMD ["uvicorn","flowrescue.web:app","--host","0.0.0.0","--port","8080"]
