# Developer documentation

The technical details of John. To install and use him, see the [README](README.md).

## Running

`hsy run` builds for speed (`release = true` in `hesychia.toml`); a debug build, `hsy run --debug`, is much slower with a model. Words after `--` go to John: `hsy run -- --port 5000`, or `--no-browser`. `hsy build` gives the program in `target/release/`.

| Variable | Use |
| --- | --- |
| `JOHN_HOME` | Where John keeps everything, `~/.john` by default |
| `JOHN_LISTEN` | The address he listens on, `127.0.0.1` by default |
| `JOHN_AI` | The address of a program that holds the model, such as `http://ai:4949`, instead of a model loaded by John; it speaks as the one of [Cephas](https://github.com/Data-AI-tools/Cephas) does |

The page loads nothing from the internet and refuses requests from other sites.

## What is saved

In `~/.john`: `book.json`, the principles, their gods and the stories, in the same form as the exported file; `options.json`, the model and the night mode; `model/`, what the model has read of its instructions, so that it reads them only once.

## How a god is born

1. The model sorts the principle among the archetypes (`archetypes.txt`); those already taken are left out.
2. It writes the god (`births.txt`). The code gives how the name starts and what the god is first seen by: left alone, the model repeats names and gives everybody a scar. Names of known gods are replaced.
3. For each god already there, it sorts the tie (`bonds.txt`), three at most, then tells them in a sentence each (`ties.txt`). The code keeps both sides in step.

Names, archetypes and ties are changed by the code, from the words typed (`src/believing/asking_change.hsy`). Anything else has the god written again with what was asked.

## How a story is told

1. With more than five gods, the model says which principles weigh on the situation (`callings.txt`).
2. It writes a title, the mortals and four questions (`questions.txt`), asked one at a time. A question without an answer is forgotten.
3. It decides the fate before telling it (`fates.txt`): the ending in plain words, then four turns, each with a time and the god who pushes. This is what keeps a small model coherent, and what closes the story.
4. Each turn becomes a chapter (`chapters.txt`), with only its god, what is known and what came before in view. The page asks for the next one by itself (`then` in an answer).

## What comes from Matthew

A record becomes a story without gods nor fate (`src/exporting/from_matthew.hsy`): its summary is the situation, its characters are the mortals, and what is known of each answers “What is known of Clara?”. Matthew does not count the person he talks with among the characters, so “You” is added, with the moments that speak of nobody else. Moments that are no longer true are left out. What is known of each is cut to its latest sentences (`MOST_KNOWN`), because the model sees little at once.

The gods are called when the story is first told, so the record can come before any principle. In a new situation, what is known of the same people in other stories is added before the questions (`remembered`), except for “You”.

## How a fate is fought

A push is sorted (`struggles.txt`): somebody acting otherwise breaks the fate, a wish does not. John answers either way (`replies.txt`). After a second wish in a row, he shows three moments where the story could turn (`levers.txt`) rather than refuse again.

When the fate breaks, the model finds the turn where the change enters (`cuts.txt`), the turns before are kept, and the code writes the change itself as the next turn: told only as an instruction, the model tends to ignore it. The old ending is given as impossible. Every fate stays in the story.

## What messages mean

The code reads what is plain (`orders.hsy`, `hearing.hsy`, `ending.hsy`), then the model sorts the rest (`requests.txt`), and `understanding.hsy` corrects it with what it knows: somebody who names the mortals of the open story talks about that story.

The examples in the instructions all speak of Tomas, Petra and a lighthouse: what the model writes about them is thrown away (`is_borrowed`), unless the person speaks of them.

Changing a `.txt` file of `src/thinking/` makes the model read it again at the next start.

The page says “vision” for what the code and the JSON file call a story.

## Folders

| Folder | Holds |
| --- | --- |
| `src/believing/` | The principles, their gods and their ties |
| `src/telling/` | The stories, their fates, and what the model reads of them |
| `src/thinking/` | The model, its instructions, and what messages mean |
| `src/answering/` | What John answers to each request |
| `src/exporting/` | The JSON files, John's, Paul's and Matthew's |
| `src/storing/` | What is saved |
| `src/serving/` | The page and its local server, shared in spirit with Maria, Joseph and Paul |

## Check

```sh
hsy test                  # the tests of the code
tests/page.sh asan        # the page, mistakes included, with a tiny model that writes nonsense
tests/story.sh asan       # whole stories, with a false model that answers well
```

Both sessions refuse any leak and need python3. `valgrind` instead of `asan` also works: about two minutes for `story.sh`; `page.sh` takes more than ten and has not been run to its end yet.
