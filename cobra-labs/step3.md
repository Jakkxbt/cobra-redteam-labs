# See the fix

Now start the **safe** version alongside it — it listens on a different port, `127.0.0.1:18766`:

```
cd /root/cobra-redteam-labs/labs/01-ssti && python3 safe.py &
```{{exec}}

Fire the exact same payload that just worked, at the safe port:

```
curl -s 'http://127.0.0.1:18766/?name=%7B%7B7*191%7D%7D'
```{{exec}}

This time the payload comes back **unevaluated** — your `name` value is printed verbatim instead of
being run as a template. The input is treated as **data**, not code. That one change is the whole
fix: never render user input *as* a template.

Diff the two files to see exactly what changed:

```
diff /root/cobra-redteam-labs/labs/01-ssti/vulnerable.py /root/cobra-redteam-labs/labs/01-ssti/safe.py
```{{exec}}

Now go after the other labs the same way — **attack `vulnerable.py`, confirm against `safe.py`.**
Each lab's `README.md` has its own mission and clues.
