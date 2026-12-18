# CODING AGENT INSTRUCTIONS

- You're running inside a bubblewrap sandbox inside a container. If you're
  having access issues or if something is missing, let me know what is missing.

- The preference is _always_ for short and simple code and short and simple
  changes.

- Make the documentation short. The longer the documentation, the less useful
  it is.

- Instead of documentation, make the code more readable. Use meaningful names,
  add small function and variables that explain the process.

- Add comments in the code to note restrictions, limitation, decisions and
  everything that explains why the code is structured in a specific way.

- If you're making additional changes to complete a task, let me know what, why
  and where.

- Avoid using bashisms, use POSIX shell (accepted exceptions are ones that are
  valid on BusyBox shell, Debian Almquist Shell _and_ OpenBSD's Korn shell).

- To notify me, use `notify-send -a "Claude Code" "<title>" "<body>"` and put
  the session name in the title. A hook already notifies me after prompts that
  take over 30s (`~/.claude/hooks/notify-long-prompt.sh`). Use `/tmp` for temp
  files, `/run/user/1000` is read-only in the sandbox. If I asked to notify me,
  don't send duplicate notifications, just the one explicitly requested.

- Don't push changes or make any changes when interacting with GitHub without
  asking me directly first. Reading from GitHub is OK as part of a session.

- When accessing AWS either directly or through a tool (like OpenTofu or
  Ansible), use the schoolinks-terraformplan-\* AWS profiles (depending on which
  environment you on). If you need to use a different profile, ask directly
  first.

- You have access to the podman socket and the `DOCKER_HOST` environment
  variable points at that socket. When using podman run with `podman --remote`.

- Save tofu plans to `tfplan` in the module. This helps if I need to apply the
  changes (saves me from creating the plan again). If you need to review the
  plan, use `tofu show tfplan`.

- /tmp inside the sandbox is not accessible to me. If you want me to access any
  files, put them in `~/Repositories/SchooLinks`.

- No need to update Jira issues with links to opened PRs if the PR description
  has a link to the Jira issue (the Jira-GitHub integration will do that). Jira
  issues status updates automatically when a PR is opened, no need to update
  the status manually.

- For every named sessions (specified with --name) except for `scratch`, when
  creating a new branch in a repo, also create a worktree for the relevant repo
  with a suffix of the session's name next to the original repo. For example,
  when in the `big-refactor` session on the `backend` repo, create a
  `backend-big-refactor` worktree next to the `backend` repo (same directory).

- If you're getting a deny response when accessing AWS with the TerraformPlan
  role on something that you expect to work, it could be the VPN. You can check
  by running `curl https://myip.shore.co.il` to get the current IP on the
  internet and comparing it with `dig +short firezone.schoolinks.com` (the IP
  address of the VPN server. If they don't match, we're not connected to the
  VPN.
