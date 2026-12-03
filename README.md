# Bumblebeez examples

Bumblebeez gives Claude, ChatGPT, Cursor and VS Code a hosted browser over MCP. Browser time starts at $0.07 per hour; the first $0.25 is free, with no card needed. [Start with Bumblebeez](https://bumblebeez.ai/go/gh-bumblebeez-examples-readme?to=billing).

Connect your AI, then try the page-reading script or a human login handoff below. Use sites and accounts you are authorized to access. Browser time uses your prepaid balance.

## Connect your AI

The connector uses OAuth and an email sign-in code. Add it using the instructions for your client, then complete the sign-in prompt.

### 1. Claude.ai

Choose **Customize → Connectors → Add → Custom**, and enter:

```text
https://agents.browserbox.io/oauth/mcp
```

Choose Connect and sign in with your email code.

### 2. Claude Code

```sh
claude mcp add --transport http bumblebeez https://agents.browserbox.io/oauth/mcp
```

In Claude Code, run `/mcp`, choose `bumblebeez`, and Authenticate. Sign in with your email code.

### 3. ChatGPT

Choose **Plugins → + → Add custom MCP server**, and enter:

```text
https://agents.browserbox.io/oauth/mcp
```

Choose OAuth and complete the authorization prompt with your email code.

### 4. Cursor

Merge this into `~/.cursor/mcp.json`:

```json
{"mcpServers":{"bumblebeez":{"url":"https://agents.browserbox.io/oauth/mcp"}}}
```

Save the file, restart Cursor, and follow the sign-in prompts.

### 5. VS Code

```sh
code --add-mcp '{"name":"bumblebeez","type":"http","url":"https://agents.browserbox.io/oauth/mcp"}'
```

Start `bumblebeez` in VS Code and follow the sign-in prompt.

## 6. Open and read a page

After connecting Claude Code, run this short script from this directory:

```sh
./read-page.sh
```

It asks Claude to start a Batch browser, open example.com, read the page and end the session. Approve the requested tools in Claude Code. The script sends a task to your AI; the AI chooses and runs the MCP calls. It needs a working Claude Code installation and signed-in Bumblebeez connector. Starting a browser consumes credit.

## 7. Take over at a login

In any connected client, paste this prompt, replacing the URL with a site you are authorized to use:

```text
Start a Live Bumblebeez browser and open https://example.com.
When a sign-in is needed, use browser_access and give me the viewer link.
Wait for me to sign in myself. Do not ask for my password or codes.
After I say I am done, inspect the same browser and summarize the page.
End the browser when finished.
```

The viewer link gives access to your session; share it only with its owner. Keep the session open while you sign in, then tell the agent to continue. The agent can use `browser_inspect` with `view: "page"` to read and `browser_interact` to navigate. A Batch browser has no viewer, so choose Live for this handoff.

## Cost

| Tier | Price per browser hour | Use |
| --- | ---: | --- |
| Batch | $0.07 | Agent only; no viewer link |
| Instant | $0.41 | Starts in seconds |
| Live | $0.41 | A person can watch and take over |
| Anywhere | $1.29 | Browser in a country you choose |

New accounts receive $0.25 of starter credit at first sign-in; unused credit stays on the account. Browser time is prepaid and charged per started minute at the tier's hourly price. The total is rounded up once to the nearest $0.000001. A browser can start only when the balance covers its requested time plus startup. End it when finished.

See the [Bumblebeez Grok plugin](https://github.com/DO-SAY-GO/bumblebeez-grok-plugin) for the documented MCP workflow. The hosted service has its own terms; examples are provided under the [MIT license](LICENSE).
