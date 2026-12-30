# John

Tell him what you believe, he tells you the future.

Each principle you give John, such as “people need attention”, becomes a god: a name, one of Carl Jung's archetypes, a body, a voice, and ties with the other gods. Then you ask how a situation will play out, he gets to know the people in it, and he tells you the story, with your principles walking among them. And when you don't like the ending, you fight it. Everything happens on your machine. It is written in [Hesychia](https://github.com/The-Hesychia-language/Hesychia).

![John telling a story](images/john.png)

**Status:** first version. The tests run on Linux; it has not been tried on a Mac yet.

## Open John

With [Hesychia](https://github.com/The-Hesychia-language/Hesychia#install) v0.3.0 or newer:

```sh
git clone https://github.com/Data-AI-tools/John.git && cd John && hsy run
```

The page opens at http://127.0.0.1:4545/. Next time, `hsy run` in this folder is enough; `git pull` first gets the latest John. He stops by himself a few seconds after you close his last tab.

To run John in containers, with his model and everything he needs, use [Cephas](https://github.com/Data-AI-tools/Cephas).

## Give him a model

John needs a local model to imagine. The one Maria, Joseph and Paul use works for him too: [Qwen3-4B-Q4_K_M.gguf](https://huggingface.co/unsloth/Qwen3-4B-GGUF/resolve/main/Qwen3-4B-Q4_K_M.gguf) (2.5 GB, Apache 2.0 licence). In the page: Options, “Choose a model”, then open the folder where it is. The model reads its instructions once, which is slow. After that, on the 4-core Linux machine used for testing, a god took 25 to 40 seconds and a chapter about a minute; each one shows as soon as it is ready.

## Talk to him

| You say | John |
| --- | --- |
| “People need attention. Fear pushes people away.” | gives each principle its god, and finds their ties |
| “call her Lyra”, “make him gentler”, “she should be the Trickster” | changes the god |
| “Lyra is the mother of Eryn”, “she and Eryn hate each other” | changes their ties |
| “Brenda and Steven are getting close. How will it play out?” | asks a few questions, then tells the story to its end |
| “No, it can't end like that” | the fate resists, and he tells you what holds it |
| “What if Steven had called her?” | the fate gives way, and the story takes another road from there |
| “What could have been changed?” | shows three moments where it could turn; answer with a number |
| “And then?” | goes on after the ending |
| “in plain words” | says what he predicts, and which principles lead there |
| “export” | hands you the JSON file |

A story is the likeliest path a small model sees through your principles, not a certainty about real people.

The left side keeps your principles, the people in your stories with what you said of them, and the visions themselves.

## With Paul

[Paul](https://github.com/Data-AI-tools/Paul) takes a concept apart into principles. Export it there, choose “+ Import a file” here, and his principles become gods; “Call the gods beneath” brings the ones they were born from.

## With Matthew

[Matthew](https://github.com/Data-AI-tools/Matthew) keeps the records of a life. Export one there, or all of them, and choose “+ Import a file” here: each record waits among your visions, with its people and what is known of them. Open it, say what you wonder about, and John tells where it leads. When you ask about somebody he met this way, he starts from what he already knows. Importing again brings the records still waiting up to date; those already told stay as they are.

John takes the summary, up to four people besides you, and the latest things known of each, not every moment.

## The JSON file

```json
{
  "principles": [
    {
      "principle": "People need attention",
      "personification": {
        "name": "Lyra",
        "archetype": "lover",
        "nature": "A young woman who wears a necklace of mirrors, and looks for a face in each one.",
        "tone": "bright, urgent, almost desperate",
        "wants": "She wants mortals to let her in before they forget how to look."
      },
      "relationships": [
        {
          "god": "Eryn",
          "principle": "Fear pushes people away",
          "relationship": "rival",
          "story": "Eryn blows out the lamp Lyra lights."
        }
      ],
      "rests_on": []
    }
  ],
  "stories": []
}
```

A `relationship` says what the other god is to this one. Each story holds its situation, its `mortals`, what is `known` of them, and its `fates`: what was `changed`, the `ending` in plain words, and the `turns`, each with the god who pushes and its chapter.

How it works, the options and the tests are in [DEV_DOC.md](DEV_DOC.md).
