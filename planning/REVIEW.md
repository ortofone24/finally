# Review of [PLAN.md](./PLAN.md)

## Questions, Clarifications, and Simplification Opportunities

### Questions and Clarifications

- [ ] Section 5 marks `OPENROUTER_API_KEY` as required but Section 9 provides `LLM_MOCK=true` as a test/development path. Should normal startup fail with a missing key, run chat in disabled/error mode, or require mock mode explicitly?
- [ ] Section 7 says trades support fractional shares, but Section 10's trade bar and Section 9's trade schema do not state a minimum quantity, maximum precision, or whether fractional quantities must be positive. What validation rules should apply?
- [ ] Section 8 defines endpoints but not their response bodies, status codes, or error shapes. Which status codes and fields should manual trades, watchlist changes, portfolio history, and chat failures expose?
- [ ] Section 7 describes a row's `added_at`, `updated_at`, and `executed_at` as ISO timestamps but does not choose a timezone or serialization convention. Should timestamps be UTC with `Z`, or another format?
- [ ] Section 10 requires watchlist "daily change %" and positions "% change," while Section 6 exposes only latest and previous price in each SSE event. Which baseline defines the daily change: seed price, prior market close, first session price, or a stored opening price?
- [ ] Section 6 says the Massive poll interval is configurable and can be 2-15 seconds, but Section 5 does not define an environment variable or default for that interval. What setting and default should be used for each tier?
- [ ] Section 9 says to load "recent conversation history" but does not define a message limit or token budget. What conversation window should determine LLM context?
- [ ] Section 7 says a portfolio snapshot is recorded every 30 seconds, immediately after each trade, and Section 10 requires a P&L chart. Should charts show an initial zero/starting-value point after database reset, and should snapshot recording continue across restarts?
- [ ] Section 9 says failed chat trades should include the error in the chat response, but the structured output schema does not provide an execution-result field. How should success, rejection, and partial multi-trade execution be represented to the frontend?
- [ ] Section 8 has no ticker-lookup or watchlist-validation endpoints or behavior. Which ticker formats are accepted, and how should unknown or invalid symbols be handled by manual, LLM, and SSE flows?

### Feedback

- Section 7 says lazy initialization creates missing tables and seeds default data "if ... tables are missing," but it is unclear whether partial schemas are migrated or recreated. This affects upgrades and Docker volumes containing an older SQLite file.
- Section 7 allows fractional shares but Section 9's validation examples do not define whether cash and position calculations round at fill time or preserve full precision. The buy/sell arithmetic and $10,000 starting balance need an explicit rounding policy for reproducible tests.
- Section 6 requires SSE to push all known tickers at a regular cadence, while also describing a cache for a single-user watchlist. It should clarify whether removing a ticker stops SSE updates immediately and whether a newly added ticker starts updates before the first market poll.
- Section 10 labels the connection state yellow as "reconnecting" and red as "disconnected," but does not define timeout or retry behavior. This can produce inconsistent UI implementations across `EventSource` implementations.
- Section 7's `chat_messages.actions` is described as trades and watchlist changes, but the LLM schema also permits a conversational response with no actions. The storage shape should distinguish no actions, successful actions, and failed actions.
- Section 9 requires auto-execution for both trades and watchlist changes, but does not state whether a malformed item in an otherwise valid response prevents all actions or whether valid items execute independently.
- Section 10 requires trade and chat interactions without confirmation, but the plan does not state whether invalid manual trade submissions remain in their input fields or reset after submission.
- Section 11's Docker volume instruction is for a POSIX-style `docker run` command, while the repository also provides Windows and macOS start scripts. The scripts should document the same container name, volume, port, and environment-file behavior, or be removed from the acceptance contract if Docker-only launch is authoritative.

### Simplification Opportunities

- Reuse one shared trade-result structure for manual and LLM trades, as suggested in the "Simplification Opportunities" section, instead of duplicating validation outcomes in API responses and chat text. It reduces branching and gives chat, persistence, and UI one consistent result shape.
- Add a small LLM action envelope containing a single status and arrays of execution results, rather than treating only the top-level `message`, `trades`, and `watchlist_changes` as sufficient. This would be clearer for partial failures and UI confirmations.
- Treat portfolio snapshots and P&L history as a single, defined testable event stream: initial snapshot, post-trade snapshot, and 30-second snapshot. This is smaller than leaving start/restart and first-point behavior implicit.
- Define the `MASSIVE_API_KEY` market poll interval as one optional environment variable with a single documented default, instead of separate free/paid tier assumptions. This gives deterministic behavior and a clear fallback while preserving tier-specific deployment configuration.
