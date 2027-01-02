# Start here

Seven steps turn a copy of this template into a working office. If an agent is setting the office up for you, it does all seven, the short command included.

1. **Name it.** Rename the folder after your agent's job.
2. **Write the commission.** In `AGENTS.md`, paste your own words about why this office exists. Keep them as you said them.
3. **Fill the charter.** Replace every `{{PLACEHOLDER}}` and `<!-- TODO -->` in `AGENTS.md`, except `{{SHORT_COMMAND}}`: step 6 fills that one. Take care over "Where you stop".
4. **Set your standing rules.** Add them to `context/status.md` in your own words.
5. **Set the launcher.** Open `start-agent.sh`, adjust it if needed, and run it.
6. **Give it a short command.** The owner should be able to type the agent's first name in any terminal. This step is not optional: without it, typing the name does nothing.
   - Run `./make-command.sh <name>`. It checks that the name is free, makes the command in `~/.local/bin` and tests it.
   - The command works at once, in new terminals and in those already open.
   - If it says the folder is not on your PATH, add the line it prints to the shell's startup file, open a new terminal and run it again.
   - Check that `AGENTS.md` now names the command under "How you are reached" (the script fills it in).
   - Tell the owner the command.
7. **Keep the beacon.** Leave `.agent-beacon` as it is. Delete it only when you close the agent, and then also run `./make-command.sh --remove <name>`.

To find anything you still need to fill in:

```bash
grep -rnE '\{\{|TODO' . --exclude-dir=.git --exclude=README.md --exclude=START-HERE.md
```
