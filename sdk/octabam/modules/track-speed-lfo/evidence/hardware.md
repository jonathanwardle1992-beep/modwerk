# Track Speed LFO — hardware evidence

**Status:** not run.

This cloud checkout has no original OS 1.40C extraction and no USB bridge to
a connected Octatrack (`/tmp/modwerk-ot.sock` absent). At draft time the
shared unit lock was held by the Trig Prob self-hosted trial
(`/opt/cursor/artifacts/octatrack-unit-lock.json`, holder
`bc-f962ad21-b411-58cf-9fd4-e569bd794592`, task MOP-3).

When the lock is free and a RAM trial is safe:

1. Fill stock_guard hashes; native-build packages.
2. USB RAM trial + self-test + Undo only (no Keep unless requested).
3. Record results here bound to the exact source/image identity.
4. Only then catalog-list (`sdk/catalog.json`) — do not force-list earlier.
