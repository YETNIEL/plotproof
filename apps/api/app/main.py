from fastapi import FastAPI
app = FastAPI(title="PlotProof API", version="0.1.0")

@app.get("/health")
def health():
    return {"status": "ok", "service": "plotproof-api", "version": "0.1.0"}

@app.get("/plots/{plot_id}/risk")
def plot_risk(plot_id: str):
    # TODO: GFW check. v0.1 stub: returns unknown until satellite check is wired.
    return {"plot_id": plot_id, "risk": "unknown", "loss_after_2020": None}
