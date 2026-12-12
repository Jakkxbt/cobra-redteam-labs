# Pick a lab

First, make sure setup finished (wait until this prints `ready`):

```
while [ ! -f /tmp/cobra-ready ] && [ ! -f /tmp/cobra-failed ]; do sleep 2; done
cat /tmp/cobra-failed 2>/dev/null || echo ready
```{{exec}}

See every lab you can play:

```
ls /root/cobra-redteam-labs/labs
```{{exec}}

| # | Lab | Bug class | Difficulty |
|---|-----|-----------|------------|
| 01 | ssti | Server-side template injection → RCE | ⭐⭐ |
| 03 | ssrf | Server-side request forgery | ⭐⭐ |
| 05 | idor | Broken access control | ⭐ |
| 07 | command-injection | OS command injection → RCE | ⭐⭐ |
| 08 | jwt-auth-bypass | JWT verification flaws | ⭐⭐⭐ |
| 09 | blind-sqli | Blind SQL injection | ⭐⭐⭐⭐ |

We'll start with **01-ssti**. Read its mission and hints:

```
cat /root/cobra-redteam-labs/labs/01-ssti/README.md
```{{exec}}
