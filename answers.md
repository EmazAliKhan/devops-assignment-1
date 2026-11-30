# DevOps Assignment 1 —Answers

Name: Emaz Ali Khan
Roll number: 65566
Section: 120823
Repository: https://github.com/EmazAliKhan/devops-assignment-1
PR (mine -> partner): https://github.com/sumaikasif/devops-assignment-1/pull/1
PR (partner -> mine): https://github.com/EmazAliKhan/devops-assignment-1/pull/3
Partner: sumaikasif
---

## Part 1: DevOps concepts

### Part 1, Task 1

**Problem 1: Slow deployment.** Developers finish a feature in two weeks, but operations deploys only once every three months. The feature waits a long time to reach users, and many changes ship together, so one bad change can break the whole release.
**DevOps fix:** CI/CD pipelines and small, frequent releases. Automation makes deploying safe and fast, so lead time drops and each release is easier to test and roll back.

**Problem 2: Blame culture.** When a release breaks, operations blames the developers. Nobody shares ownership, so people hide mistakes instead of reporting them early.
**DevOps fix:** A blameless culture and shared responsibility. Dev and ops work together, run blameless post-mortems, and improve the process instead of blaming a person.

### Part 1, Task 2

The eight stages of the DevOps lifecycle, in order, with a free tool from the course:

1. **Plan** — GitHub Projects / Trello
2. **Code** — Git and GitHub
3. **Build** — npm / Maven
4. **Test** — JUnit / pytest
5. **Release** — GitHub Actions
6. **Deploy** — GitHub Actions / Ansible
7. **Operate** — systemd (systemctl)
8. **Monitor** — journalctl / Prometheus

### Part 1, Task 3

CALMS = Culture, Automation, Lean, Measurement, Sharing. One concrete action each:

- **Culture:** Run a blameless review after every failed merge or outage, so people report problems honestly.
- **Automation:** Write a script to back up the project and schedule it with cron instead of doing it by hand.
- **Lean:** Commit small changes often instead of one big commit at the end.
- **Measurement:** Track the four DORA metrics (deploy frequency, lead time, change failure rate, time to restore) in the repo.
- **Sharing:** Review each other's pull requests and leave helpful comments, and share notes in the repo.

### Part 1, Task 4

**(a) DORA metrics**
- Speed: **Deployment Frequency**, **Lead Time for Changes**
- Stability: **Change Failure Rate**, **Time to Restore Service**

**(b) Three Ways**
- Automated test that fails a push within minutes → **Feedback**
- Blameless review after an outage → **Continual learning**
- Releasing small changes every day instead of one big release → **Flow**

---

## Part 2: Linux command line

### Part 2, Task 1
Commands:
```bash
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```
Output:
```
emaz@Asus:~/devops-assignment-1$ ls -R ~/assignment/linux
/home/emaz/assignment/linux:
data

/home/emaz/assignment/linux/data:
archive  reports

/home/emaz/assignment/linux/data/archive:

/home/emaz/assignment/linux/data/reports:

```
Explanation:
`mkdir -p` creates the parent folders too, so `assignment/linux/data/reports` and `.../archive` are created in one go without errors if they already exist. `ls -R` lists the folders recursively so we can see the whole tree.

### Part 2, Task 2
Commands:
```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
```
Output:
```
emaz@Asus:~/assignment/linux$ ls -l
total 4
drwxr-xr-x 4 emaz emaz 4096 Nov 26 20:40 data
-rw-r----- 1 emaz emaz    0 Nov 26 20:43 report.txt
-rwxr-xr-- 1 emaz emaz    0 Nov 26 20:43 run.sh

```
Screenshot: ![Part 2 Task 2](screenshots/p2t2.png)

Explanation:
- `640` on report.txt = owner `rw-`, group `r--`, others `---`. The owner can read and write, the group can only read, everyone else gets nothing.
- `754` on run.sh = owner `rwx`, group `r-x`, others `r--`. The owner can read, write and execute; the group can read and execute; others can only read.

### Part 2, Task 3
Commands:
```bash
cd ~/assignment/linux
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep -c ERROR server.log
grep -c WARN server.log
grep ERROR server.log | grep disk
```
Output:
```
emaz@Asus:~/assignment/linux$ grep -c ERROR server.log
5
emaz@Asus:~/assignment/linux$ grep -c WARN server.log
2
emaz@Asus:~/assignment/linux$ grep ERROR server.log | grep disk
ERROR disk full
ERROR disk full
ERROR disk full

```
Explanation:
`grep -c ERROR` counts lines containing ERROR = 5. `grep -c WARN` counts WARN lines = 2. The pipe sends only ERROR lines into a second grep, which keeps only the ones that also contain "disk" = 3 lines.

### Part 2, Task 4
Commands:
```bash
sleep 600 &
ps -ef | grep '[s]leep 600'
kill 1255
ps -ef | grep '[s]leep 600'
sleep 600 &
ps -ef | grep '[s]leep 600'
kill -9 1296
ps -ef | grep '[s]leep 600'
```
Output:
```
emaz@Asus:~/assignment/linux$ sleep 600 &
ps -ef | grep '[s]leep 600'
[1] 1255
emaz        1255     356  0 20:57 pts/0    00:00:00 sleep 600
emaz@Asus:~/assignment/linux$ kill 1255
[1]+  Terminated                 sleep 600
emaz@Asus:~/assignment/linux$ ps -ef | grep '[s]leep 600'
emaz@Asus:~/assignment/linux$ sleep 600 &
ps -ef | grep '[s]leep 600'
[1] 1296
emaz        1296     356  0 20:58 pts/0    00:00:00 sleep 600
emaz@Asus:~/assignment/linux$ kill -9 1296
ps -ef | grep '[s]leep 600'
[1]+  Killed                     sleep 600

```
Screenshot: ![Part 2 Task 4](screenshots/p2t4.png)

Explanation:
Plain `kill` sends SIGTERM (signal 15), which politely asks the process to stop and lets it clean up — the shell reports "Terminated". `kill -9` sends SIGKILL (signal 9), which the process cannot catch or ignore — it dies immediately, reported as "Killed". Use SIGTERM first; use SIGKILL only when a process ignores SIGTERM or is stuck.

### Part 2, Task 5
Commands:
```bash
whoami
groups
sudo apt update
```
Output:
```
-rwxr-xr-x 1 emaz emaz 191288 Nov 26 21:00 p2t4.png
emaz@Asus:~/assignment/linux$ whoami
emaz
emaz@Asus:~/assignment/linux$ groups
emaz adm cdrom sudo dip plugdev users
emaz@Asus:~/assignment/linux$ sudo apt update
[sudo: authenticate] Password:
Get:26 http://archive.ubuntu.com/ubuntu resolute-backports/universe amd64 Components [1056 B]
Fetched 5261 kB in 5s (1163 kB/s)
95 packages can be upgraded. Run 'apt list --upgradable' to see them.

```
Explanation:
`whoami` shows the current user is `emaz`. `groups` shows the groups that user belongs to — including `sudo`, which is the group allowed to run commands as superuser. Using `sudo` runs just one command with elevated rights, while the normal shell stays a normal user — so a typo or bad command cannot damage the whole system. Staying logged in as root means every command runs with full power and one mistake can break the machine.

---


## Part 3: Git and GitHub

### Part 3, Task 1
Commands:
```bash
mkdir -p ~/devops-assignment-1
cd ~/devops-assignment-1
git init
git config user.name "Emaz Ali Khan"
git config user.email ">>> PASTE YOUR EMAIL HERE <<<"
git config user.name
git config user.email
```
Output:
```
emaz@Asus:~/devops-assignment-1$ git config user.name
Emaz Ali Khan
emaz@Asus:~/devops-assignment-1$ git config user.email
emaz.kiet26@gmail.com

```
Explanation:
`git init` creates the hidden `.git` folder that turns this folder into a repository. `git config user.name` and `user.email` set the identity recorded on every commit; the last two commands show the saved values.

### Part 3, Task 2
Commands:
```bash
touch README.md answers.md
printf '*.log\ntmp/\n.env\n' > .gitignore
touch server.log
mkdir -p tmp && touch tmp/placeholder.txt
touch .env
git status
git add README.md answers.md .gitignore
git commit -m "Part 3: repo skeleton with README, answers, gitignore"
```
Output:
```
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore
        README.md
        answers.md
        greeting.txt
        notes.md

nothing added to commit but untracked files present (use "git add" to track)
emaz@Asus:~/devops-assignment-1$ git add README.md answers.md .gitignore notes.md greeting.txt screenshots scripts tips
emaz@Asus:~/devops-assignment-1$ git commit -m "Part 3: repo skeleton with README, answers, gitignore"
[main (root-commit) 05ec5c2] Part 3: repo skeleton with README, answers, gitignore
 5 files changed, 3 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 README.md
 create mode 100644 answers.md
 create mode 100644 greeting.txt
 create mode 100644 notes.md

```
Explanation:
`.gitignore` lists `*.log`, `tmp/` and `.env`, so `git status` does not show `server.log`, the `tmp/` folder, or `.env`. Only `README.md`, `answers.md` and `.gitignore` are staged and committed. The ignored files stay on disk but Git never tracks them.

### Part 3, Task 3
Commands:
```bash
nano README.md
git status
git add README.md
git status
git commit -m "Part 3: update README"
git status
```
Output:
```
emaz@Asus:~/devops-assignment-1$ git add README.md
emaz@Asus:~/devops-assignment-1$ git status
On branch main
Your branch is up to date with 'origin/main'.

Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   README.md

emaz@Asus:~/devops-assignment-1$ git commit -m "Part 3: update README"
[main b29539a] Part 3: update README
 1 file changed, 2 insertions(+)
emaz@Asus:~/devops-assignment-1$ git status
On branch main
Your branch is ahead of 'origin/main' by 1 commit.
  (use "git push" to publish your local commits)

nothing to commit, working tree clean

```
Explanation:
1. After editing README.md, `git status` shows it under "Changes not staged" — the change is in the **working directory**.
2. After `git add`, `git status` shows it under "Changes to be committed" — the change is now in the **staging area**.
3. After `git commit`, `git status` says "nothing to commit, working tree clean" — the change is saved in the **repository**.

### Part 3, Task 4
Commands:
```bash
git remote add origin git@github.com:EmazAliKhan/devops-assignment-1.git
git branch -M main
git push -u origin main
git remote -v
git log --oneline
```
Output:
```
emaz@Asus:~/devops-assignment-1$ git push -u origin main
Enumerating objects: 4, done.
Counting objects: 100% (4/4), done.
Delta compression using up to 12 threads
Compressing objects: 100% (2/2), done.
Writing objects: 100% (4/4), 344 bytes | 344.00 KiB/s, done.
Total 4 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
To github.com:EmazAliKhan/devops-assignment-1.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
emaz@Asus:~/devops-assignment-1$ git remote -v
origin  git@github.com:EmazAliKhan/devops-assignment-1.git (fetch)
origin  git@github.com:EmazAliKhan/devops-assignment-1.git (push)
emaz@Asus:~/devops-assignment-1$ git log --oneline
05ec5c2 (HEAD -> main, origin/main) Part 3: repo skeleton with README, answers, gitignore

```
Explanation:
`git remote add origin` links the local repo to the empty GitHub repo using the SSH URL. `git push -u origin main` uploads the commits and remembers the upstream, so later `git push` is enough. `git remote -v` shows the saved URL and `git log --oneline` shows the commit history.

---

## Part 4: Branching, merge conflicts and pull requests

### Part 4, Task 1
Commands:
```bash
cd ~/devops-assignment-1
git checkout -b add-notes
echo "line one" > notes.md
git add notes.md && git commit -m "Add notes.md"
echo "line two" >> notes.md
git add notes.md && git commit -m "Edit notes.md"
git checkout main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```
Output:
```
emaz@Asus:~/devops-assignment-1$ git checkout -b add-notes
Switched to a new branch 'add-notes'
emaz@Asus:~/devops-assignment-1$ echo "line one" > notes.md
emaz@Asus:~/devops-assignment-1$ git add notes.md && git commit -m "Add notes.md"
[add-notes 121c310] Add notes.md
 1 file changed, 1 insertion(+)
emaz@Asus:~/devops-assignment-1$ echo "line two" >> notes.md
emaz@Asus:~/devops-assignment-1$ git add notes.md && git commit -m "Edit notes.md"
[add-notes 26c7b13] Edit notes.md
 1 file changed, 1 insertion(+)
emaz@Asus:~/devops-assignment-1$ git checkout main
Switched to branch 'main'
Your branch is up to date with 'origin/main'.
emaz@Asus:~/devops-assignment-1$ git merge add-notes
Updating 43fae3b..26c7b13
Fast-forward
 notes.md | 2 ++
 1 file changed, 2 insertions(+)
emaz@Asus:~/devops-assignment-1$ git branch -d add-notes
Deleted branch add-notes (was 26c7b13).
emaz@Asus:~/devops-assignment-1$ git log --oneline --graph
* 26c7b13 (HEAD -> main) Edit notes.md
* 121c310 Add notes.md
* 43fae3b (origin/main) Part 3: Git workflow evidence
* b29539a Part 3: update README
* b551525 Part 2: Linux command line
* 6d87ba5 Part 1: DevOps concepts
* b0d9764 Add answers.md header
* 05ec5c2 Part 3: repo skeleton with README, answers, gitignore
emaz@Asus:~/devops-assignment-1$

```
Explanation:
The merge was a **fast-forward** because `main` had not moved since `add-notes` was created — Git simply moved the `main` pointer forward to the branch's last commit (`26c7b13`). No separate merge commit was needed because there were no diverging changes.

### Part 4, Task 2
Commands:
```bash
cd ~/devops-assignment-1
echo "Hello from main" > greeting.txt
git add greeting.txt && git commit -m "greeting from main"
git checkout -b branch-a
echo "Hello from A" > greeting.txt
git add greeting.txt && git commit -m "greeting from A"
git checkout main
git checkout -b branch-b
echo "Hello from B" > greeting.txt
git add greeting.txt && git commit -m "greeting from B"
git checkout main
git merge branch-a
git merge branch-b
cat greeting.txt
```
Output:
```
emaz@Asus:~/devops-assignment-1$ echo "Hello from main" > greeting.txt
emaz@Asus:~/devops-assignment-1$ git add greeting.txt && git commit -m "greeting from main"
[main 2f8e4bc] greeting from main
 1 file changed, 1 insertion(+)
emaz@Asus:~/devops-assignment-1$ git checkout -b branch-a
Switched to a new branch 'branch-a'
emaz@Asus:~/devops-assignment-1$ echo "Hello from A" > greeting.txt
emaz@Asus:~/devops-assignment-1$ git add greeting.txt && git commit -m "greeting from A"
[branch-a 0c78c33] greeting from A
 1 file changed, 1 insertion(+), 1 deletion(-)
emaz@Asus:~/devops-assignment-1$ git checkout main
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
emaz@Asus:~/devops-assignment-1$ git checkout -b branch-b
Switched to a new branch 'branch-b'
emaz@Asus:~/devops-assignment-1$ echo "Hello from B" > greeting.txt
emaz@Asus:~/devops-assignment-1$ git add greeting.txt && git commit -m "greeting from B"
[branch-b c13d898] greeting from B
 1 file changed, 1 insertion(+), 1 deletion(-)
emaz@Asus:~/devops-assignment-1$ git checkout main
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
emaz@Asus:~/devops-assignment-1$ git merge branch-a
Updating 2f8e4bc..0c78c33
Fast-forward
 greeting.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
emaz@Asus:~/devops-assignment-1$ git merge branch-b
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
emaz@Asus:~/devops-assignment-1$

emaz@Asus:~/devops-assignment-1$ cat greeting.txt
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b

```
Explanation:
`<<<<<<< HEAD` marks the version from the current branch (`main`, which now has branch-a's content), `=======` separates the two versions, and `>>>>>>> branch-b` marks the end of the incoming version from branch-b. Git cannot resolve this automatically because both branches changed **the same line** in different ways — only a human knows which version (or combination) to keep.
Commands to resolve:
```bash
nano greeting.txt    # keep both lines, delete the marker lines
git add greeting.txt
git commit -m "Resolve greeting conflict: keep both A and B"
cat greeting.txt
```
Output:
```
emaz@Asus:~/devops-assignment-1$ nano greeting.txt
emaz@Asus:~/devops-assignment-1$ git add greeting.txt
emaz@Asus:~/devops-assignment-1$ git commit -m "Resolve greeting conflict: keep both A and B"
[main 54ecdb2] Resolve greeting conflict: keep both A and B
emaz@Asus:~/devops-assignment-1$ cat greeting.txt

Hello from A
Hello from B
```
Explanation:
I kept both greetings on separate lines and removed all three conflict markers, then `git add` told Git the conflict is resolved and `git commit` finished the merge.

### Part 4, Task 3
Commands (run in the partner fork folder):
```bash
git clone git@github.com:EmazAliKhan/devops-assignment-1-sumaikasif.git sumaikasif-fork
cd sumaikasif-fork
git checkout -b add-emaz-tip
mkdir -p tips
nano tips/emaz.md
git add tips/emaz.md
git commit -m "Add Emaz's DevOps tip"
git push -u origin add-emaz-tip
```
Output:
```
emaz@Asus:~/devops-assignment-1$ cd ~
emaz@Asus:~$ git clone git@github.com:EmazAliKhan/devops-assignment-1-sumaikasif.git sumaikasif-fork
Cloning into 'sumaikasif-fork'...
remote: Enumerating objects: 14, done.
remote: Counting objects: 100% (14/14), done.
remote: Compressing objects: 100% (8/8), done.
remote: Total 14 (delta 3), reused 13 (delta 2), pack-reused 0 (from 0)
Receiving objects: 100% (14/14), done.
Resolving deltas: 100% (3/3), done.
emaz@Asus:~$ cd sumaikasif-fork
emaz@Asus:~/sumaikasif-fork$ git checkout -b add-emaz-tip
Switched to a new branch 'add-emaz-tip'
emaz@Asus:~/sumaikasif-fork$ mkdir -p tips
emaz@Asus:~/sumaikasif-fork$ nano tips/emaz.md
emaz@Asus:~/sumaikasif-fork$ git add tips/emaz.md
emaz@Asus:~/sumaikasif-fork$ git commit -m "Add Emaz's DevOps tip"
[add-emaz-tip 47d2411] Add Emaz's DevOps tip
 1 file changed, 3 insertions(+)
 create mode 100644 tips/emaz.md
emaz@Asus:~/sumaikasif-fork$ git push -u origin add-emaz-tip
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Delta compression using up to 12 threads
Compressing objects: 100% (3/3), done.
Writing objects: 100% (4/4), 432 bytes | 432.00 KiB/s, done.
Total 4 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
remote:
remote: Create a pull request for 'add-emaz-tip' on GitHub by visiting:
remote:      https://github.com/EmazAliKhan/devops-assignment-1-sumaikasif/pull/new/add-emaz-tip
remote:
To github.com:EmazAliKhan/devops-assignment-1-sumaikasif.git
 * [new branch]      add-emaz-tip -> add-emaz-tip
branch 'add-emaz-tip' set up to track 'origin/add-emaz-tip'.

```
PR links:
- My PR to partner (sumaikasif): https://github.com/sumaikasif/devops-assignment-1/pull/1
- Partner's PR to me: https://github.com/EmazAliKhan/devops-assignment-1/pull/3
Explanation:
I forked sumaikasif's repository, cloned it locally, created the branch `add-emaz-tip`, added `tips/emaz.md` with three lines of DevOps advice using nano, committed, and pushed the branch. I opened a pull request to sumaikasif's main branch. I also reviewed sumaikasif's pull request to my repository: I left two comments, approved the changes, and merged it.

### Part 4, Task 4
Commands:
```bash
cd ~/devops-assignment-1
echo "Part 6 notes placeholder" >> notes.md
git add notes.md
git commit -m "Add Part 6 notes

Closes #1"
git push
```
Output:
```
emaz@Asus:~/sumaikasif-fork$ cd ~/devops-assignment-1
emaz@Asus:~/devops-assignment-1$ echo "Part 6 notes placeholder" >> notes.md
emaz@Asus:~/devops-assignment-1$ git add notes.md
emaz@Asus:~/devops-assignment-1$ git commit -m "Add Part 6 notes
> Closes #1"
[main 4541492] Add Part 6 notes Closes #1
 1 file changed, 1 insertion(+)
emaz@Asus:~/devops-assignment-1$ git push
Enumerating objects: 24, done.
Counting objects: 100% (23/23), done.
Delta compression using up to 12 threads
Compressing objects: 100% (14/14), done.
Writing objects: 100% (21/21), 1.67 KiB | 342.00 KiB/s, done.
Total 21 (delta 8), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (8/8), completed with 1 local object.
To github.com:EmazAliKhan/devops-assignment-1.git
   43fae3b..4541492  main -> main
```
Issue link: https://github.com/EmazAliKhan/devops-assignment-1/issues/1
Explanation:
The commit message contains `Closes #1`, so when the commit reached `main` on GitHub, the issue was closed automatically by GitHub's keyword linking. The issue `Add Part 6 notes` had the `documentation` label as the task asked.

---


## Part 5: Services, environment variables and SSH

### Part 5, Task 1
Commands:
```bash
sudo systemctl status apache2
sudo systemctl stop apache2
systemctl is-active apache2
sudo systemctl start apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
journalctl -u apache2 --since today
```
Output:
```
emaz@Asus:~/devops-assignment-1$ sudo systemctl stop apache2
emaz@Asus:~/devops-assignment-1$ sudo systemctl is-active apache2
inactive
emaz@Asus:~/devops-assignment-1$ sudo systemctl start apache2
emaz@Asus:~/devops-assignment-1$ sudo systemctl enable apache2
Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
emaz@Asus:~/devops-assignment-1$ systemctl is-enabled apache2
enabled
emaz@Asus:~/devops-assignment-1$ journalctl -u apache2 --since today
Nov 30 18:31:45 Asus systemd[1]: Starting apache2.service - The Apache HTTP Server...
Nov 30 18:31:45 Asus systemd[1]: Started apache2.service - The Apache HTTP Server.
Nov 30 18:32:29 Asus systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Nov 30 18:32:29 Asus systemd[1]: apache2.service: Deactivated successfully.
Nov 30 18:32:29 Asus systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Nov 30 18:32:40 Asus systemd[1]: Starting apache2.service - The Apache HTTP Server...
Nov 30 18:32:40 Asus systemd[1]: Started apache2.service - The Apache HTTP Server.
emaz@Asus:~/devops-assignment-1$

```
Screenshot: ![Part 5 Task 1](screenshots/p5t1.png)

Explanation:
`systemctl start` runs the service right now, in this boot. `systemctl enable` does not start it now; it only tells systemd to start it automatically on every boot. So `start` is about the present moment, `enable` is about the future.

### Part 5, Task 2
Commands:
```bash
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV
```
Output:
```
emaz@Asus:~/devops-assignment-1$ export APP_ENV=staging
emaz@Asus:~/devops-assignment-1$ echo $APP_ENV
staging
emaz@Asus:~/devops-assignment-1$ printenv APP_ENV
staging

```
New terminal check:
```bash
echo $APP_ENV
```
Output:
```
emaz@Asus:~$ echo $APP_ENV

emaz@Asus:~$

```
Explanation:
`export` only sets the variable in the current shell session. A new terminal starts a fresh session, so `APP_ENV` is empty there. To make it permanent, add `export APP_ENV=staging` to `~/.bashrc`.

### Part 5, Task 3
Commands:
```bash
sudo systemctl start ssh
ssh-copy-id localhost
ssh localhost
whoami
exit
echo "Hello from Emaz" > hello-from-emaz.txt
scp hello-from-emaz.txt localhost:~/
ssh localhost 'cat ~/.ssh/authorized_keys'
```
Output:
```
emaz@Asus:~/devops-assignment-1$ sudo systemctl start ssh
emaz@Asus:~/devops-assignment-1$ ssh-copy-id localhost
/usr/bin/ssh-copy-id: INFO: Source of key(s) to be installed: "/home/emaz/.ssh/id_ed25519.pub"
The authenticity of host 'localhost (127.0.0.1)' can't be established.
ED25519 key fingerprint is: SHA256:liACCOjo5KgbpXxAv+rBb2Q84THhOloX9HshKqCIoK0
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
/usr/bin/ssh-copy-id: INFO: attempting to log in with the new key(s), to filter out any that are already installed
/usr/bin/ssh-copy-id: INFO: 1 key(s) remain to be installed -- if you are prompted now it is to install the new keys
emaz@localhost's password:

Number of key(s) added: 1

Now try logging into the machine, with: "ssh 'localhost'"
and check to make sure that only the key(s) you wanted were added.

emaz@Asus:~/devops-assignment-1$ ssh localhost
Welcome to Ubuntu 26.04.1 LTS (GNU/Linux 6.18.58.1-microsoft-standard-WSL2 x86_64)

 * Documentation:  https://docs.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Mon Nov 30 18:39:28 PKT 2026

  System load:  0.13                Processes:             41
  Usage of /:   0.2% of 1006.85GB   Users logged in:       1
  Memory usage: 6%                  IPv4 address for eth0: 192.168.100.10
  Swap usage:   0%

  => /usr/src/linux-headers-6.18.58.1-microsoft-standard-WSL2 is using 100.0%
     of 96MB

 * Canonical Workshop gives developers fast, composable, reproducible, and
   secure developer environments that are perfect for agentic workflows.

   https://ubuntu.com/workshop
emaz@Asus:~$ whoami
emaz
emaz@Asus:~$ exit
logout
Connection to localhost closed.
emaz@Asus:~/devops-assignment-1$ echo "Hello from Emaz" > hello-from-emaz.txt
emaz@Asus:~/devops-assignment-1$ scp hello-from-emaz.txt localhost:~/
hello-from-emaz.txt                                                                   100%   16    23.0KB/s   00:00
emaz@Asus:~/devops-assignment-1$ ssh localhost 'cat ~/.ssh/authorized_keys'
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIExigANjMMWGsNxjSBctejG80eWHS8Wj6ufZjd5nLL4y emaz.kiet26@gmail.com
emaz@Asus:~/devops-assignment-1$

```
Explanation:
I used `ssh localhost` as the solo fallback because a physical partner machine was not available. I generated a key pair and installed the public key on the local machine with `ssh-copy-id`, allowing me to log in and copy files without a password. The private key (`id_ed25519`) must stay secret on my machine; if it is shared, anyone who has it can log in as me to every machine where my public key is installed. The public key is safe to copy around.

---


## Part 6: Bash scripting and cron

### Part 6, Task 1
Script `scripts/sys_report.sh`:
```bash
#!/bin/bash
HOST=$(hostname)
DATE=$(date +%Y-%m-%d)
USER_NAME=$(whoami)
echo "Hostname: $HOST"
echo "Date: $DATE"
echo "User: $USER_NAME"
df -h /
```
Run:
```bash
chmod +x scripts/sys_report.sh
./scripts/sys_report.sh
```
Output:
```
emaz@Asus:~/devops-assignment-1$ nano scripts/sys_report.sh
emaz@Asus:~/devops-assignment-1$ chmod +x scripts/sys_report.sh
emaz@Asus:~/devops-assignment-1$ ./scripts/sys_report.sh
Hostname: Asus
Date: 2026-11-30
User: emaz
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.9G  954G   1% /
emaz@Asus:~/devops-assignment-1$

```
Explanation:
`$(...)` is command substitution: it runs the command and stores its output in the variable. `hostname` gives the machine name, `date +%Y-%m-%d` gives today in YYYY-MM-DD, `whoami` gives the user, and `df -h /` shows disk usage of the root filesystem in human-readable form.

### Part 6, Task 2
Script `scripts/backup_linux.sh`:
```bash
#!/bin/bash
SRC="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TS=$(date +%Y-%m-%d-%H%M)
if [ ! -d "$SRC" ]; then
  echo "ERROR: source $SRC does not exist" >&2
  exit 1
fi
mkdir -p "$DEST"
tar -czf "$DEST/linux-$TS.tar.gz" -C "$HOME/assignment" linux
echo "Backup created: $DEST/linux-$TS.tar.gz"
```
Run normally:
```bash
chmod +x scripts/backup_linux.sh
./scripts/backup_linux.sh
```
Output:
```
emaz@Asus:~/devops-assignment-1$ nano scripts/backup_linux.sh
emaz@Asus:~/devops-assignment-1$ chmod +x scripts/backup_linux.sh
emaz@Asus:~/devops-assignment-1$ ./scripts/backup_linux.sh
Backup created: /home/emaz/assignment/backups/linux-2026-11-30-1848.tar.gz
emaz@Asus:~/devops-assignment-1$

```
Run with missing source:
```bash
mv ~/assignment/linux ~/assignment/linux_renamed
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux_renamed ~/assignment/linux
```
Output:
```
emaz@Asus:~/devops-assignment-1$ mv ~/assignment/linux ~/assignment/linux_renamed
emaz@Asus:~/devops-assignment-1$ ./scripts/backup_linux.sh
ERROR: source /home/emaz/assignment/linux does not exist
emaz@Asus:~/devops-assignment-1$ echo $?
1
emaz@Asus:~/devops-assignment-1$ mv ~/assignment/linux_renamed ~/assignment/linux
emaz@Asus:~/devops-assignment-1$

```
Explanation:
The script first checks whether the source folder exists. If not, it prints an error to stderr and exits with code 1, so any program or cron job that runs it knows it failed. `mkdir -p` creates the backup folder if missing, and `tar -czf` makes the compressed archive with the timestamp in the name.

### Part 6, Task 3
Script `scripts/site_check.sh`:
```bash
#!/bin/bash
URL="http://localhost"
CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")
if [ "$CODE" = "200" ]; then
  echo "OK"
else
  echo "FAIL $CODE"
  exit 1
fi
```
Run with server up:
```bash
sudo systemctl start apache2
./scripts/site_check.sh
echo $?
```
Output:
```
emaz@Asus:~/devops-assignment-1$ sudo systemctl start apache2
emaz@Asus:~/devops-assignment-1$ ./scripts/site_check.sh
OK
emaz@Asus:~/devops-assignment-1$ echo $?
0

```
Run with server down:
```bash
sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
sudo systemctl start apache2
```
Output:
```
emaz@Asus:~/devops-assignment-1$ sudo systemctl start apache2
./scripts/site_check.sh
FAIL 000
emaz@Asus:~/devops-assignment-1$ echo $?
1
emaz@Asus:~/devops-assignment-1$ sudo systemctl start apache2

```
Explanation:
`curl -s -o /dev/null -w "%{http_code}"` fetches the page quietly, throws the body away, and prints only the HTTP status code. If it is 200 the site is healthy and the script exits 0; otherwise it prints FAIL with the code and exits 1.

### Part 6, Task 4
Commands:
```bash
crontab -e
```
Line added (absolute paths):
```
*/2 * * * * /home/emaz/devops-assignment-1/scripts/site_check.sh >> /home/emaz/assignment/cron.log 2>&1
```
Wait at least 5 minutes with WSL open, then:
```bash
crontab -l
tail ~/assignment/cron.log
```
Output:
```
emaz@Asus:~/devops-assignment-1$ crontab -e
no crontab for emaz - using an empty one
Select an editor.  To change later, run select-editor again.
  1. /bin/nano        <---- easiest
  2. /usr/bin/vim.basic
  3. /usr/bin/vim.tiny
  4. /bin/ed

Choose 1-4 [1]: 1
crontab: installing new crontab
emaz@Asus:~/devops-assignment-1$ crontab -l
# Edit this file to introduce tasks to be run by cron.
#
# Each task to run has to be defined through a single line
# indicating with different fields when the task will be run
# and what command to run for the task
#
# To define the time you can provide concrete values for
# minute (m), hour (h), day of month (dom), month (mon),
# and day of week (dow) or use '*' in these fields (for 'any').
#
# Notice that tasks will be started based on the cron's system
# daemon's notion of time and timezones.
#
# Output of the crontab jobs (including errors) is sent through
# email to the user the crontab file belongs to (unless redirected).
#
# For example, you can run a backup of all your user accounts
# at 5 a.m every week with:
# 0 5 * * 1 tar -zcf /var/backups/home.tgz /home/
#
# For more information see the manual pages of crontab(5) and cron(8)
#
# m h  dom mon dow   command
*/2 * * * * /home/emaz/devops-assignment-1/scripts/site_check.sh >> /home/emaz/assignment/cron.log 2>&1
emaz@Asus:~/devops-assignment-1$
emaz@Asus:~/devops-assignment-1$ tail ~/assignment/cron.log
OK

```
Explanation:
`*/2 * * * *` means every 2 minutes. `>>` appends output, and `2>&1` sends error output to the same file, so the log has everything. I used absolute paths because cron runs with a minimal environment and may not find scripts by relative path.
Time fields (written, not installed):
- (a) every day at 14:30 → `30 14 * * *`
- (b) every Monday to Friday at 06:00 → `0 6 * * 1-5`

---
