# See the fix — in your browser

Now start the **safe** version alongside it, also on `0.0.0.0`, on a different port (`18766`):

```
cd /root/cobra-redteam-labs/labs/01-ssti && python3 safe.py --host 0.0.0.0 >/tmp/ssti-safe.log 2>&1 &
```{{exec}}

Open the safe app in a new tab:

👉 **[Open the safe app]({{TRAFFIC_HOST1_18766}})**

Fire the exact same payload that just worked — put **`?name={{7*191}}`** on the end of this app's URL.

This time it comes back **unevaluated**: the page prints `Hello {{7*191}}` literally instead of `Hello 1337`.
Your input is treated as **data**, not code. That one change is the whole fix — never render user
input *as* a template.

See exactly what changed between the two:

```
diff /root/cobra-redteam-labs/labs/01-ssti/vulnerable.py /root/cobra-redteam-labs/labs/01-ssti/safe.py
```{{exec}}

Now go after the other labs the same way — **attack it, confirm the fix.** Each lab's `README.md` has
its own mission and clues.
