# Student Rescue Agent
Local single-operator demo, not a public deployment. Python 3.11+ recommended.
1. Open this folder in VS Code.
2. Run schema.sql in your existing Supabase project's SQL Editor.
3. Copy .env.example to .env and fill credentials. Keep the service role key server-side. Choose a Gemini model available to your key.
4. Windows PowerShell: `py -m venv .venv`; `.venv\Scripts\python.exe -m pip install -r requirements.txt`; `.venv\Scripts\python.exe -m uvicorn app:app --host 127.0.0.1 --port 8000`.
5. macOS: `python3 -m venv .venv`; `.venv/bin/python -m pip install -r requirements.txt`; `.venv/bin/python -m uvicorn app:app --host 127.0.0.1 --port 8000`.
6. Visit http://127.0.0.1:8000. Submit an example; inspect the activity log and Supabase tables. Manually change status to in_progress or resolved.
The agent performs actual function calls and database operations. Department routing is an internal database field, not a delivered notification. No authentication, external messaging, emergency dispatch, or automated physical resolution. Do not expose this server publicly or use real sensitive student data. Dashboard counts cover up to 50 recent tickets. Model availability and live credentials must be tested locally.
