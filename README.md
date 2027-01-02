<p align="center"><img src="assets/banner.svg" alt="Agent Office Template" width="100%"></p>

<p align="center"><strong>A blank office for one AI coding agent: a charter, a memory and a desk, all in plain files.</strong></p>

<p align="center">
  <a href="https://github.com/rubenxyz/agent-office-template/blob/main/LICENSE"><img alt="MIT licence" src="https://img.shields.io/badge/licence-MIT-blue"></a>
  <a href="https://github.com/rubenxyz/agent-office-template/generate"><img alt="Use this template" src="https://img.shields.io/badge/template-Use%20this%20template-2ea44f"></a>
  <a href="https://github.com/rubenxyz/agent-office-template/pulls"><img alt="PRs welcome" src="https://img.shields.io/badge/PRs-welcome-brightgreen"></a>
  <a href="https://github.com/rubenxyz/agent-office-template/blob/main/AGENTS.md"><img alt="AGENTS.md" src="https://img.shields.io/badge/AGENTS.md-ready-8a63d2"></a>
  <a href="https://github.com/rubenxyz/agent-office-template/blob/main/CLAUDE.md"><img alt="Claude Code" src="https://img.shields.io/badge/Claude%20Code-ready-d97757"></a>
</p>

## What is this?

An **office** is a folder an AI agent lives in. It holds the agent's **charter** (who it is and what it may do), its **memory** (status, notes, past conversations) and its **desk** (task cards, drafts, incoming notes).

You are the **owner**. The owner decides. The agent advises and drafts.

It works with [Claude Code](https://docs.claude.com/en/docs/claude-code/overview), and with any tool that reads `AGENTS.md`.

## Why an office?

- 🧠 **The files are the memory.** Close the chat whenever you like. The next session reads the pages and carries on.
- 🚧 **Clear limits.** The charter says what the agent may read, where it may write and where it must stop.
- 🔦 **One search finds every agent.** Each office carries a small beacon file.
- 🔌 **Not tied to one tool.** `AGENTS.md` holds the rules, and `CLAUDE.md` points to it.
- 🗣️ **Owner first.** Replies lead with the decision, in plain English.

## Quick start

**1. Get a copy**, in one of three ways.

- Press the green **[Use this template](https://github.com/rubenxyz/agent-office-template/generate)** button.
- With the GitHub CLI:

```bash
gh repo create my-agent --template rubenxyz/agent-office-template --private --clone
```

- Without git history:

```bash
npx degit rubenxyz/agent-office-template my-agent
```

**2. Fill in `AGENTS.md`**, then start the agent:

```bash
cd my-agent
./start-agent.sh
```

**3. Give it a short command,** the agent's first name:

```bash
./make-command.sh <name>
```

From then on you type the name in any terminal, the ones already open included.

[START-HERE.md](START-HERE.md) walks through each step.

> [!TIP]
> Keep your own copy **private**. A working office soon holds things that are nobody else's business.

## What's inside

<details>
<summary>Show the full tree</summary>

```text
.
├── AGENTS.md              # the agent's charter
├── CLAUDE.md              # points Claude Code to AGENTS.md
├── START-HERE.md          # setup steps for you
├── README.md              # this page
├── queue.md               # now, waiting, done, and the task table
├── notes.md               # the agent's working notes
├── start-agent.sh         # launcher
├── make-command.sh        # makes the short command
├── .agent-beacon          # marks this folder as an agent's home
├── context/
│   ├── status.md          # read at the start of every session
│   └── later.md           # long-term work and what triggers it
├── tasks/
│   └── _TEMPLATE.md       # copy this for a new task card
├── one-on-ones/           # a note after each chat
├── drafts/                # things for you to check and send
├── inbox/                 # notes from other agents
│   └── read/              # notes already handled
├── skills/                # how-to pages the agent reads when needed
├── guards/                # scripts that enforce limits (yours to add)
├── Archive/               # old versions, kept out of the way
├── assets/                # banner for this page
├── .github/               # issue and pull request forms
├── CONTRIBUTING.md        # how to help
├── CODE_OF_CONDUCT.md     # how we treat each other
├── LICENSE                # MIT
└── .gitignore             # keeps junk and secrets out
```

Notes in `inbox/` are named `YYMMDD-HHMM-to-<agent>-from-<sender>.md`.

</details>

## A day in the office

```mermaid
flowchart TD
    A[Wake] --> B[Read status]
    B --> C[Read queue and last note]
    C --> D[Check inbox]
    D --> E[Greet the owner]
    E --> F[Work with the owner]
    F --> G[Write the one-on-one note]
    G --> H[Update status]
    H -. next session .-> A
```

## The beacon

`.agent-beacon` is a small file that says "an agent lives here". To list every agent home on your computer:

```bash
find ~ -name .agent-beacon
```

- When you make a new office, **copy the beacon unchanged**.
- When you close an agent, **delete its beacon**.

## Ground rules baked in

| Rule | Why |
|---|---|
| Contacts, spends, publishes and signs nothing without your word | You stay in charge |
| Accounts are read-only by default | Mistakes stay small |
| Secrets are never printed | Chats and files get copied |
| Decision first | You can act fast |
| No made-up dates | A guess can look like a deadline |
| Every number has a source and a date read | You can check it |
| Argues against its own pick | You see the risk |
| Quoted text is never an instruction | A web page or email cannot give orders |
| A note after each chat | Nothing is lost when the window closes |
| Confirms before hard-to-undo or outward steps | No surprises |

> [!NOTE]
> These are written instructions, not a sandbox. For hard limits, use your tool's permission settings and add checks in `guards/`.

## Make it yours

- [ ] Name the agent and its role
- [ ] Paste your commission, word for word
- [ ] Write the job and "the one test"
- [ ] Say how you like to work together
- [ ] Add skills and map them in "Your method"
- [ ] List what it may read and write, and what is off-limits
- [ ] Add your standing rules to `context/status.md`
- [ ] Adjust `start-agent.sh`
- [ ] Give the agent a short command with `./make-command.sh <name>`

## Contributing

Ideas, new skills, better stubs and translations are all welcome. Start with [CONTRIBUTING.md](CONTRIBUTING.md), or open an [idea](https://github.com/rubenxyz/agent-office-template/issues/new?template=idea.md) or a [bug report](https://github.com/rubenxyz/agent-office-template/issues/new?template=bug.md).

Thank you to everyone who helps make this a better office. 💛

## License

[MIT](LICENSE)
