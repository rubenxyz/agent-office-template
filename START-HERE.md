# Start here

Six steps turn a copy of this template into a working office.

1. **Name it.** Rename the folder after your agent's job.
2. **Write the commission.** In `AGENTS.md`, paste your own words about why this office exists. Keep them as you said them.
3. **Fill the charter.** Replace every `{{PLACEHOLDER}}` and `<!-- TODO -->` in `AGENTS.md`. Take care over "Where you stop".
4. **Set your standing rules.** Add them to `context/status.md` in your own words.
5. **Set the launcher.** Open `start-agent.sh`, adjust it if needed, and run it. A shell alias gives you a short command.
6. **Keep the beacon.** Leave `.agent-beacon` as it is. Delete it only when you close the agent.

To find anything you still need to fill in:

```bash
grep -rnE '\{\{|TODO' . --exclude-dir=.git --exclude=README.md --exclude=START-HERE.md
```
