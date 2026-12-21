# CBMS Foundation

Work only in AvinashBanVSE/cbms-fasttrack. Start each task from current main on a dedicated branch. Submit one focused PR per coherent batch. Management reviews and merges.
Keep business modules out of scope. Preserve tenant isolation, authorization, audit invariants and separate database roles. Never use production data, credentials or remote databases.
Use bash tools/setup.sh and bash tools/check.sh. Run focused checks while editing. Before integration run the full applicable suite, including PostgreSQL tests for database changes. Report missing checks and failures explicitly. Do not weaken existing tests or thresholds.
Do not infer business rules from chat history. Use approved requirements and report ambiguous dependencies before changing shared contracts.
