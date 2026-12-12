# Break it — in your browser

Start the **vulnerable** SSTI target. We bind it to `0.0.0.0` so Killercoda can show it in your
browser (a service on `127.0.0.1` only is *not* reachable from the browser — that was the old trap):

```
cd /root/cobra-redteam-labs/labs/01-ssti && python3 vulnerable.py --host 0.0.0.0 >/tmp/ssti-vuln.log 2>&1 &
```{{exec}}

Give it a second, then open it in a new browser tab:

👉 **[Open the vulnerable app]({{TRAFFIC_HOST1_18765}})**

You'll see `Hello world`. The injectable bit is the `name` parameter — add **`?name=hi`** to the end
of that URL in the address bar and the page becomes `Hello hi`. It's echoing your input straight back.

Now stop feeding it a word and feed it **template syntax**. Change the URL's `name` value to a bit of
maths in Jinja2 brackets — use an *unusual* sum so a coincidental number can't fool you:

```
?name={{7*191}}
```

So the full address bar reads `…/?name={{7*191}}`. If the page shows **`Hello 1337`**, the server
*evaluated your expression* — that's confirmed **Jinja2 SSTI**, the first rung on the ladder to
running commands on the box.

Prefer the terminal? Same probe with curl (braces URL-encoded so the shell doesn't mangle them):

```
curl -s 'http://127.0.0.1:18765/?name=%7B%7B7*191%7D%7D'
```{{exec}}

> The whole skill: watch how input is handled, form a hypothesis, prove it with one clean test.
