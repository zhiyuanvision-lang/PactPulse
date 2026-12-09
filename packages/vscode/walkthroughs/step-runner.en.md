### Step 2: Debug `.http`, REST & SSE Streams Locally

Paste any `.http` request block (with `###` separators and `{{var}}` substitutions) into PactPulse Studio or call `pactpulse_send_request`:

- Measures millisecond `latencyMs`
- Parses `text/event-stream` SSE frames into a live chunk timeline
- Masks `Authorization: Bearer ****` and `x-api-key: ****` headers automatically
