from fastapi import FastAPI

app = FastAPI()

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/api/profile")
def profile():
    return {"name": "YFJ", "title": "SDE(Not Really)", "links": ["https://github.com/you", "https://linkedin.com/temp"]}

