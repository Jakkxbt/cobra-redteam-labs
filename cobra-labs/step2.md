# Break it

Start the **vulnerable** SSTI target — it listens on `127.0.0.1:18765`:

```
cd /root/cobra-redteam-labs/labs/01-ssti && python3 vulnerable.py &
```{{exec}}

Give it a second, then poke the injectable `name` parameter with a plain word:

```
curl -s 'http://127.0.0.1:18765/?name=hi'
```{{exec}}

You get `Hello hi`. Now stop feeding it a word and feed it **template syntax**. The hint said: try a
little *maths* in the right brackets — an unusual sum, so a coincidental number can't fool you.

The payload is `{{7*191}}`. We send it **URL-encoded** (`%7B%7B` = `{{`, `%7D%7D` = `}}`) so the
shell doesn't mangle the braces:

```
curl -s 'http://127.0.0.1:18765/?name=%7B%7B7*191%7D%7D'
```{{exec}}

If `Hello 1337` comes back, the server **evaluated your expression** — that's confirmed **Jinja2 SSTI**,
and from an evaluated Jinja2 expression it's a known path to running commands on the box. The lab
README's later hints take you the rest of the way to RCE.

> This is the whole skill: watch how input is handled, form a hypothesis, prove it with one clean test.
