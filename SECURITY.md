# Security Policy

## Supported Versions

This repository is a teammate-contributed (`2026-09-03`) snapshot with Windows batch launchers. Active development and security updates are maintained in `rohith45637/ai-1-to-1-interview`.

## Reporting a Vulnerability

- **Contact:** `rohiithsaravanakumar@gmail.com`
- **Subject Prefix:** `[SECURITY] new-interview`
- **Include:** Steps to reproduce, affected file/endpoint, and impact.

## Repository Security Practices

- Never commit `.env` files, compiled `__pycache__/*.pyc` artifacts, or SQLite `.db` files.
- Use `backend/.env.example` as a template for local `GEMINI_API_KEY` configuration.
- Restrict `CORS_ORIGINS` before deploying beyond local development.
