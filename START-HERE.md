# Start here

Seven steps turn a copy of this template into a working office. If an agent is setting the office up for you, it does all seven, the short command included.

1. **Name it.** Rename the folder after your agent's job.
2. **Write the commission.** In `AGENTS.md`, paste your own words about why this office exists. Keep them as you said them.
3. **Fill the charter.** Replace every `{{PLACEHOLDER}}` and `<!-- TODO -->` in `AGENTS.md`. Take care over "Where you stop".
4. **Set your standing rules.** Add them to `context/status.md` in your own words.
5. **Set the launcher.** Open `start-agent.sh`, adjust it if needed, and run it.
6. **Give it a short command.** The owner should be able to type the agent's first name in any terminal. This step is not optional: without it, typing the name does nothing.
   - Check that the name is free: `type <name>` should say "not found".
   - Add one line to the shell's startup file (`~/.bashrc`, `~/.zshrc`, or the file it loads aliases from; use the one that already holds the other agents' commands, if there is one):

     ```bash
     alias <name>='"/full/path/to/this/office/start-agent.sh"'
     ```

   - Test it in a new shell: `bash -ic 'type <name>'` (or `zsh -ic`).
   - Write the command in `AGENTS.md`, under "How you are reached".
   - Tell the owner the command, and that it works in a new terminal.
7. **Keep the beacon.** Leave `.agent-beacon` as it is. Delete it only when you close the agent.

To find anything you still need to fill in:

```bash
grep -rnE '\{\{|TODO' . --exclude-dir=.git --exclude=README.md --exclude=START-HERE.md
```
