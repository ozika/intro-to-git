# Introduction to Git: Time Travel is Real
### Speaker notes / narration script

A working script for the talk — written out in full sentences so the
delivery feels natural, but light enough to depart from on the day. It
follows the slide order in `index.qmd`. Where useful, it expands the
bullet points from the brief into something you can actually say out loud.

---

## Title

Open with the title itself: *time travel is real* — and then deliver on
the promise. Today's session is about a tool that lets you undo mistakes,
revisit old ideas, and never again wonder "wait, which version of this
file is the right one?" That tool is Git, and by the end of the hour you
should feel ready to start using it on your own projects.

---

## Session objectives

Today we'll cover four things, building from the ground up:

1. What version control actually *is*, and what Git specifically does for
   you
2. The handful of core ideas you need before anything else makes sense:
   repositories, commits, branches, commit messages, and remotes
3. GitHub — the most common place to host and share Git repositories, and
   how it turns version control into *collaboration*
4. How we, as a lab, set Git up on real projects — so that what you learn
   today maps directly onto what you'll do tomorrow

The aim isn't to make you a Git expert in one sitting. It's to give you
a correct mental model — once that's in place, the commands become much
easier to remember, because they finally make sense.

---

## What is version control?

Let's start from the actual problem, because Git will feel like a strange
solution until you've felt the problem yourself.

Version control, at its core, is about keeping track of *different
versions of the same thing* over time — without losing any of them, and
crucially, without losing track of which one is which.

Two examples that will likely sound familiar:

- You're writing a manuscript. You need the full version for the journal,
  a shortened version for a ten-minute conference talk, and — after that
  inevitable rejection — an adapted version for a different journal with
  different formatting requirements. That's three related-but-different
  versions of "the same" document, evolving at the same time.
- You're running an experiment, and you want to try a new condition, a new
  stimulus set, or a tweak to the analysis. You're fairly confident you'll
  want to go back to the original version too — maybe because the new idea
  doesn't pan out, maybe because you need both for the paper.

In both cases, what we actually want is simple to *say*: keep every
version, know what's different between them, and be able to switch between
them freely. What we usually end up *doing* is a different story.

---

## Sound familiar?

This is the part where I show you something everyone in the room has
done. *(Show the slide with the cascade of file names.)*

We start with `manuscript.docx`. Then we make a change we're not sure
about, so we duplicate it: `manuscript_v2.docx`. Then a co-author makes
edits: `manuscript_v2_edits_AB.docx`. Then it's ready — or so we think —
`manuscript_v3_FINAL.docx`. Then the reviewers get involved, and somehow,
two "FINAL"s later, we're looking at
`manuscript_v3_FINAL_FINAL_USE_THIS_ONE.docx`.

Pause here — this always gets a knowing laugh, and that's the point. Ask
the room: *which one of these is actually current right now?* Nobody can
answer with confidence, including whoever made the files. And that's
really the whole problem in one slide:

- You can't tell, at a glance, what changed between any two versions
- There's no record of *why* a change was made — only a slightly
  more elaborate file name
- The moment two people touch the project at once, the naming scheme
  collapses entirely
- And one careless click can quietly delete — or overwrite — the only
  copy of the version you actually needed

This isn't a moral failing. It's what happens when you try to do version
control with a tool — the file system — that was never built for it.

---

## Instead — use Git!

Here's the reframe: what if, instead of *you* inventing a naming scheme to
track versions, the *computer* tracked them for you — accurately, silently,
and forever?

That is precisely what Git does. With Git, there is only **one** file, or
one project folder, visible on your computer at any time. But hidden
underneath it, every version you've ever asked Git to remember is still
there, intact, waiting to be revisited.

This unlocks something genuinely powerful: you can keep a steady **main
line of work** — the version heading towards submission — while, in
parallel, a **second, experimental line** quietly explores a new idea.
Neither disturbs the other. If the experiment works out, you bring the
useful parts back together. If it doesn't, you simply... stop looking at
that branch. Nothing is lost, nothing is broken, and nothing needed to be
duplicated to make this possible.

*(Point at the diagram.)* This is the shape we'll keep coming back to all
session: a chain of commits moving forward in time, with branches forking
off to explore, and — eventually — rejoining.

---

## Many ways to talk to Git

Before we dive into commands, it's worth being upfront: Git is a piece of
software that runs on your computer, and there is more than one way to
interact with it.

- The **command line** — what we'll use today. It feels the least
  friendly at first, but it's the version every tutorial, every textbook,
  and (increasingly) every AI assistant teaches first — because it works
  identically everywhere, on every machine, with no exceptions.
- **Sourcetree** — a graphical client that draws your branch structure as
  an actual picture, which some people find much easier to reason about.
- **GitHub Desktop** — a simple visual app that covers the everyday
  basics: stage, commit, push, pull.
- **VS Code** and most modern code editors — Git support is built directly
  into the interface, so you can commit without ever leaving your editor.

The reassuring part: these are not competing systems. They are different
windows onto the *same* underlying repository. Whatever you do in one is
immediately visible in the others. Learn the command line first — it will
make everything else, including these graphical tools, easier to
understand — and feel free to add a visual tool later if it suits how you
think.

---

## Initialising a repository

Let's get concrete. Imagine a folder on your computer with a single file
in it. Right now, as far as your computer is concerned, it's just an
ordinary folder — Git has never heard of it.

To change that, we run one command, from inside that folder:

```bash
git init
```

And Git replies — politely, and only once:

```
Initialized empty Git repository in
talks/2026-intro-to-git/.git/
```

What just happened? Git created a hidden folder called **`.git`** right
there inside your project. That folder *is* the repository — a small,
self-contained database that will hold every version of every file you
choose to track, from this point forward.

Two things worth saying out loud here:

- This is a **one-time** step. You run `git init` once per project, and
  from then on Git is quietly watching.
- And — this is important — **never delete the `.git` folder**. Because it's
  hidden, it's tempting to remove when tidying up. Doing so doesn't tidy
  anything; it permanently destroys your project's entire history, with
  absolutely no way to get it back. If you remember one warning from this
  talk, make it this one.

---

## Tracking changes: staging and commits

So Git is now watching the folder. But "watching" isn't the same as
"remembering" — for that, we need to be explicit. Every time we want Git
to permanently remember a particular state of our work, we do **two**
things, in order.

**Step one — staging.** We tell Git exactly *which* changes we want it to
include in the next snapshot:

```bash
git add manuscript.txt
```

Or, if we've changed several files and want to bundle them all together:

```bash
git add -A
```

**Step two — committing.** We bundle everything we just staged into one
permanent, timestamped snapshot:

```bash
git commit -m "Added results section to manuscript"
```

A useful image for "commit": think of it as a rung on a ladder through
time. Each rung is a labelled, fixed point — and you can always climb back
down to it, in whatever order you like, no matter how far you've climbed
since.

Now, every commit Git creates gets a long, unique identifying string —
something like `f217d9f46d1c989de5eabf24c0f49abf3045152a`. Accurate, but
not the kind of thing any human remembers. That's exactly why we *also*
attach a short, human-written **commit message** — a one-line note to your
future self (or your collaborators) about *what* changed and, ideally,
*why*:

```bash
git commit -m "commit message"
```

*(Point at the commit-chain diagram.)* Stretch this over a real project
and you get exactly this: a chain of commits, each with its hash and its
message — a readable history of how the work actually unfolded.

---

## Branches

Up to now, every commit has simply moved us one step further along a
single timeline. But quite often, that's not enough — what if we want to
develop *two* versions of the same project side by side? A leaner version
for the lab meeting, say, and a fuller one heading for the journal.

This is exactly what **branches** are for.

```bash
# see which branches already exist
git branch

# create a new one
git branch lab-version
```

Every Git project starts life with one branch, by convention called
**`main`** — though you'll still occasionally meet older projects that
call it `master`. When you create a new branch, give it a name that says
*why* it exists — `lab-version`, `pilot-study`, `fix-typo` — because six
months from now, you will be very glad you did.

*(Point at the two-branches diagram.)* Notice the shape: both lines share
the same early history, then split apart and develop independently —
each one free to gather its own commits without affecting the other.

---

## Branches: a word of caution

A few ideas here trip people up at first — not because they're
complicated, but because they're a genuinely new way of thinking about
"where am I right now?"

- At any given moment, you can only **be in one place** in the entire
  history of the project. Git calls this place `HEAD`. Switching branches
  literally moves you there.
- It is therefore essential to always know **which branch you're
  currently on**. `git status` and `git branch` will tell you, instantly,
  every single time — get into the habit of checking.
- And yes — history *can* be rewound, edited, or rewritten. But doing so
  safely is genuinely an advanced skill, with sharp edges. In almost every
  situation you'll encounter, it is far easier — and far safer — to start
  a *new* branch than to try to undo an old one.

If there's one rule of thumb to leave this slide with, it's this: **when
in doubt, branch — don't rewrite.** A new branch costs you nothing and can
always be deleted later. Rewritten history can be very difficult, or even
impossible, to put back together.

---

## Remote: sharing your work with the world

Everything we've discussed so far has happened entirely on your own
computer. That's already useful — but Git was designed, from its very
first version, with collaboration in mind. Sharing your work with others
isn't a bolt-on feature; it's baked into how Git works.

A few key ideas:

- A **remote** is simply a copy of your repository, hosted somewhere else
  — almost always, in practice, on **GitHub**.
- Just as your local repository has branches, the remote has its own
  branches too — and the two sets mirror each other.
- To connect your local project to a remote for the first time, you give
  that remote a name and a URL:

```bash
git remote add origin <git-repo-url>
```

- From then on, you can send your work there — this is called "pushing":

```bash
git push -u origin <branch-name>
```

A small but liberating detail: `origin` is just the *conventional* name
people give to their main remote, and `<branch-name>` is whatever branch
you want to send. You're free to call either one whatever you like:

```bash
git push -u orbit nasa
```

*(Point at the local-remote diagram.)* This is the picture to keep in
mind: your local branches and the remote's branches sit side by side.
`push` sends your changes outward; `pull` brings everyone else's changes
back in.

---

## A simple solo workflow

Let's turn all of this into a routine — something you can run on autopilot
once it's in your fingers. Here's a reliable sequence for working on a
project mostly by yourself:

```bash
# 1. at the start of every working session
git pull                          # fetch any changes made elsewhere
git checkout working-branch       # switch to your working branch

# 2. ... do your work, e.g. "add a new analysis" ...

# 3. record what you did
git add manuscript.txt
git commit -m "Added script for new analysis in manuscript.txt"

# 4. share it
git push -u origin working-branch
```

If you remember nothing else from this slide, remember the rhythm: **pull
early, commit often, push when you're ready to share.** Small, frequent
commits with clear, specific messages will save you — and anyone who later
has to understand your project, including future-you — an enormous amount
of time.

---

## A collaborative workflow

The moment other people start working on the same project, a little extra
care goes a long way towards keeping everyone's work safe and untangled.
The shape is similar — just a bit more deliberate about where you start
and where your changes land:

```bash
git checkout main                  # make sure you start from `main`
git pull                           # get everyone else's latest changes

git checkout -b working-branch     # create *and* switch to a new branch

# ... do your work, e.g. "add a new analysis" ...

git add manuscript.txt                                            # stage your changes
git commit -m "Added script for new analysis in manuscript.txt"   # commit your changes

git push -u origin working-branch  # send your branch to the remote
```

The detail worth pausing on: this last command sends your work to
**`origin/working-branch`** — *not* to `main`. Your collaborators'
work on `main` remains completely untouched. Your changes sit safely on
their own branch on the remote, ready for the next step...

---

## Merging on GitHub: pull requests

...which is where they get *combined*. And — perhaps surprisingly — that
combination usually doesn't happen on the command line at all. It happens
on GitHub, through its web interface.

*(Show a screenshot of opening a Pull Request on GitHub.)*

The mechanism is called a **Pull Request** — literally, "please *pull* my
changes into yours." It's a request, addressed to your collaborators (or
to your future self), to take what's on your branch and merge it into
`main`.

Why does this extra step matter? Because it creates a natural moment for
**review**. Someone else can read through exactly what you propose to
change, comment on specific lines, ask questions, suggest edits — all
*before* anything touches the shared `main` branch.

This is, genuinely, one of Git's most valuable features for collaborative,
reproducible science: every proposed change is visible, can be discussed
in context, and is permanently recorded — long after the conversation that
produced it would otherwise have been forgotten.

---

## Practicalities: installing Git

Enough theory — let's get it onto your machine. The steps differ slightly
by operating system.

**Windows.** Install **Git for Windows**, from `git-scm.com`. This does
something quietly very useful: it also installs **Git Bash**, a terminal
that understands the Unix-style commands we've been using all session —
the same commands you'll find in essentially every tutorial, textbook, and
forum post online. You *can* use the Command Prompt or PowerShell instead,
but their everyday syntax is different, and you'll spend more time
translating than learning. Start with Git Bash.

**macOS.** Git is very often pre-installed — check first with
`git --version`. If it's missing, install it via the Xcode Command Line
Tools, or with Homebrew (`brew install git`), and use the built-in
Terminal.

**Linux.** Almost certainly already there, or one line away via your
package manager — `sudo apt install git` on Debian-based systems. Use your
regular terminal.

---

## Practicalities: authentication

One last hurdle before you can push to GitHub: proving that you are, in
fact, you. There are three common ways to do this:

- **HTTPS** — a username and a personal access token
- **SSH** — a cryptographic key pair; by a wide margin, the **most
  common** choice for everyday work, and the one we'd recommend you set up
- **GitHub CLI** (`gh auth login`) — a small helper tool that configures
  the others for you

Let's focus on SSH, because the underlying idea is genuinely elegant —
and once you understand it, the setup steps stop feeling like magic.

*(Point at the SSH diagram.)* You generate a *pair* of keys: a **private**
key, which never leaves your computer, and a matching **public** key,
which you upload to GitHub. The two are mathematically linked, but the
public one is, by design, useless on its own — it can verify that a
message came from the holder of the private key, without ever revealing
what that private key is.

The setup, in practice, looks like this:

```bash
# 1. generate a new key pair
ssh-keygen -t ed25519 -C "your_email@example.com"

# 2. start the agent and register your key
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/<keyname>

# 3. copy the PUBLIC key and add it to your GitHub account
cat ~/.ssh/<keyname>.pub

# 4. test the connection
ssh -T git@github.com
```

Full step-by-step instructions — including how to configure
`~/.ssh/config` for multiple keys — are in this gist:
`gist.github.com/ozika/821795a4e07a0b3d7cba5a0da0320519`. Walk through it
once, slowly, and you'll likely never have to think about it again.

---

## Setting up a Git project in the UMI Lab

Everything so far has been general-purpose Git knowledge. This slide is
where it becomes *our* practice — the conventions the lab actually follows,
documented in full on the UMI Lab Wiki
(`ozika.github.io/umi-lab-wiki/tutorials/git-project-setup.html`).

The short version, as a checklist:

1. Name your main repository `[project]-main` (or `-root`). For larger
   projects, split the work across separate repositories — one each for
   **task**, **analysis**, **website**, and so on.
2. Keep **data separate from code**, always. Data does not belong in
   GitHub — lab datasets live on **GIN**, and you upload to it with
   `gin upload .`.
3. Add a **root flag file** — a small, often-hidden file like
   `.root-yourname-flag` — so that scripts can reliably find the project's
   base folder no matter where they're run from (`groo` in Python, `here`
   in R rely on exactly this).
4. Record your software environment, so others (and future-you) can
   recreate it: `renv` for R, `conda env export` or `requirements.txt`
   for Python.
5. Always include a clear **`.gitignore`** — telling Git what *not* to
   track — and a **`README.md`** explaining what the project is and how to
   use it.

If you're starting a new project after today, this checklist — and the
wiki page behind it — is exactly where to begin.

---

## Some file formats are more "Git-friendly" than others

A practical note before we close: Git was designed to track **plain-text**
files, line by line. That's what makes it possible for Git to show you
precisely *what* changed between two versions — and even to combine
changes made independently by different people.

- **A great fit:** `.txt`, `.md`, `.qmd`/`.Rmd`, `.py`, `.R`, `.csv`,
  `.json`, `.yml` — and most everyday images (`.png`, `.jpg`).
- **A poor fit:** large binary files — videos, raw datasets, compiled
  programs. Git keeps a full copy of *every* version of these forever, so
  they make a repository balloon in size very quickly.

One nuance worth flagging: images are stored *as a whole*, not line by
line, so Git can't show you what changed *inside* one the way it can for a
text file. That's fine — they're usually small enough that this doesn't
matter in practice. It's the large binary files you want to keep well
away from your repository.

---

## Git do's and don'ts

A short list to close on — the practical equivalent of "things I wish
someone had told me on day one."

**Don't:**

- Commit large files. Anything north of roughly **50 MB** needs special
  handling (tools like Git LFS exist for exactly this), and ideally
  shouldn't be anywhere near a code repository in the first place.
- Put a Git repository inside a folder that's synced by a cloud service —
  Google Drive, Dropbox, OneDrive. Both Git and the sync service will try
  to manage the same files at the same time, and the result ranges from
  "confusing" to "a corrupted repository that's difficult to recover."

**Do:**

- Commit early, and often. Small, focused commits are easier to read,
  easier to review, and — crucially — easier to undo than one enormous
  commit covering a week of work.
- Write your commit messages *for your future self*. "What changed, and
  why" is a two-second habit that will save you hours, repeatedly, for as
  long as the project lives.
- Keep code and data apart: code in Git, data on GIN (or another proper
  data store built for the job).

---

## Thank you / Questions

Close by returning to the title: time travel really is real — every commit
you make from today onward is a point you can return to, compare against,
or build forward from. The goal of the next few weeks isn't to memorise
every command; it's to start using `git add`, `git commit`, and `git push`
often enough that they stop feeling like commands and start feeling like
muscle memory. That's genuinely all it takes.

Open the floor for questions — and if anyone wants to set up SSH keys or
initialise their first repository right now, this is the moment to do it
together.
