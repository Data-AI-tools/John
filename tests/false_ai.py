"""Passes for the program that holds the model, and answers as a good one would, for tests/story.sh.

It sorts by looking for the words in the text, and writes what each of John's instructions asks for.
Usage: python3 tests/false_ai.py <port>
"""
import http.server
import json
import re
import sys

FATE = """ They part at the station, and he keeps the scarf.
1. Today | {0} | Brenda calls Steven, and he lets it ring.
2. A week later | {1} | Steven buys two tickets, and says nothing.
3. In March | {0} | Brenda finds the tickets, and waits.
4. One morning | {1} | They part at the station."""


def write(name, text, first):
    if name == "births":
        start = re.search("Name starts with: (.*)", text)[1]
        return f" People do it every day.\nName: **{start}entha**\nNature: A woman who carries a lamp — and never sleeps.\nVoice: soft, near\nWants: She wants to be seen."
    if name == "ties":
        return " One lights a lamp, the other blows it out.\n2. They share a house.\n3. They never met by day."
    if name == "questions":
        return " The Two Lamps\nMortals: Brenda, Steven\n1. What does Brenda do when nobody calls?\n2. Does Steven say what he fears?"
    if name == "fates":
        gods = re.findall("\n(\\w+), The", text) or ["Nobody"]
        count = int(re.search("Turns: (\\d)", text)[1])
        return "\n".join(FATE.format(gods[0], gods[-1]).split("\n")[:count + 1])
    if name == "chapters":
        return "The kitchen smells of rain.\n\n“Stay,” she says. He looks at the door. And th"
    if name == "levers":
        return " Steven answers the phone.\n2. Brenda asks him about the tickets.\n3. Steven stays."
    return " Listen, I will tell me something. It is true. It hurts. And more."


def sort(name, words, text):
    if name == "bonds":
        return words.index("rival")
    if name == "requests" and "believe" in text:
        return words.index("principle")
    if name == "requests" and "How will" in text:
        return words.index("situation")
    found = [i for i, word in enumerate(words) if word in text]
    return found[0] if found else words.index("question") if name == "requests" else 0


class Answers(http.server.BaseHTTPRequestHandler):
    def do_POST(self):
        asked = json.loads(self.rfile.read(int(self.headers["Content-Length"])))
        found = {"ready": True, "position": 0, "problem": "", "written": ""}
        if self.path == "/sort":
            found["position"] = sort(asked["name"], asked["words"], asked["text"])
        if self.path == "/write":
            found["written"] = write(asked["name"], asked["text"], asked["first"])
        body = json.dumps(found).encode()
        self.send_response(200)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *_):
        pass


http.server.ThreadingHTTPServer(("127.0.0.1", int(sys.argv[1])), Answers).serve_forever()
