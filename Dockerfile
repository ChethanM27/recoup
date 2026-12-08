# Recoup needs only the Python standard library, so there is no
# requirements.txt and no pip install step.
FROM python:3.11-slim

WORKDIR /app
COPY . .

# Public demo defaults: canned model replies and the mock Razorpay transport.
# No API keys are needed or read. Override LLM_PROVIDER at runtime to use a real model.
ENV LLM_PROVIDER=demo \
    PYTHONUNBUFFERED=1 \
    PORT=8000

EXPOSE 8000

# serve.py reads $PORT, which the host sets.
CMD ["python", "serve.py"]
