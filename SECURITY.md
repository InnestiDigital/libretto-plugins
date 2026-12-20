# Security Policy

## Reporting a Vulnerability

Please do **not** open a public GitHub issue for security vulnerabilities, credential leaks, or tenant-isolation concerns.

- **Email:** [info@innestidigital.it](mailto:info@innestidigital.it)
- **RFC 9116 policy:** [https://librettocms.com/.well-known/security.txt](https://librettocms.com/.well-known/security.txt)
- **Preferred languages:** English, Italian

Include a clear description, affected version or endpoint, and minimal reproduction steps. Never attach real user credentials or visitor PII.

## Supported Versions

| Version | Supported |
| :--- | :---: |
| `1.2.x` (`main`) | Yes |
| `< 1.2.0` | No |

## Scope & Security Model

- This repository contains **zero** embedded credentials or production secrets.
- `libretto-files` (`@librettocms/files-mcp`) runs locally over stdio, reads only the explicit file paths requested by the user/client, and uploads strictly to the configured `LIBRETTO_URL` using `LIBRETTO_MCP_TOKEN`.
- Visitor form submissions and member records on the remote MCP endpoint are blocked by default (`token_visitor_data_denied`); access requires explicit per-token opt-in by a human in **Account › Agents**.
- Production releases and destructive operations require explicit human confirmation (`publish` / `destructive`).
