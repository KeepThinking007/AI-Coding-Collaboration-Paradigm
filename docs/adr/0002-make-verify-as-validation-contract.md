# Use make verify As The Validation Contract

Status: accepted

We use `make verify` as the single validation contract because this template must remain technology-neutral while still giving humans, AI agents, and CI one command that proves a change is ready to review. Adopter projects map `make verify` to their own formatting, linting, typechecking, testing, security, and documentation checks.

