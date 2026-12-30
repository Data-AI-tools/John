#!/bin/bash
# Plays whole stories, from the principles to a changed fate, with a false model that answers well, and refuses any leak.
# Usage: tests/story.sh valgrind | asan
set -u
cd "$(dirname "$0")/.."
before() {
    python3 -I tests/false_ai.py $((PORT + 1)) & AI=$!
    trap 'kill $AI; rm -rf "$WORK"' EXIT
    export JOHN_AI=http://127.0.0.1:$((PORT + 1))
    sleep 1
}
. tests/session.sh
arrive

# Matthew's records wait for the gods.
says "Whose future shall we look at" "$(ask import "" "" "$(cat tests/data/records.json)")"
says "know all of this" "$(ask import "" "" "$(cat tests/data/records.json)")"
says "What do you wonder about" "$(ask open Clara "" "")"
says "will wait for us on the left" "$(ask wonder Clara "" "$(printf '\nWill we make up?')")"
says "Will we make up?" "$(ask open Clara "" "")"
says "Clara is pregnant" "$(ask character "" "" Clara)"

# A situation waits for its gods, who are born one after the other.
says "what moves people" "$(ask question "" "" "Brenda and Steven are getting close. How will it play out?")"
says '"then":{"action":"wake"' "$(ask question "" "" "I believe that people need attention; fear pushes people away. Fear pushes people away")"
says "Now I can look at what you asked me" "$(ask wake "" "" "")"
says "Everyone is here" "$(ask wake "" "" "")"
says "already with us" "$(ask principle "" "" "People need attention")"
# The name of the first god that is not the one given.
other() { web -X POST "http://127.0.0.1:$PORT/home" | python3 -I -c 'import json,sys; print([g for g in [p["god"] for p in json.load(sys.stdin)["principles"]] if g != sys.argv[1]][0])' "$1"; }
FIRST=$(other "")
says "Rival: " "$(ask god "" "$FIRST" "")"

# The person corrects them.
says "Lyra, the " "$(ask question "" "$FIRST" "call her Lyra")"
says "already somebody" "$(ask question "" Lyra "call her Lyra")"
says "Which god do you mean" "$(ask question "" "" "make her gentler, this god")"
says "the Trickster" "$(ask question "" Lyra "make this god the trickster")"
says "Lyra, the " "$(ask question "" Lyra "make this god gentler")"
says "Child: " "$(ask question "" "" "Lyra is the mother of $(other Lyra)")"
says "Lyra, the " "$(ask reborn "" Lyra "")"

# John asks, then tells.
says "The Two Lamps" "$(ask confirm "" "" "$(printf 'situation\nyes')")"
says "The Two Lamps" "$(ask ready "" "" "$(printf 'Brenda and Steven are getting close\nyes')")"
says "Does Steven" "$(ask hear "The Two Lamps" "" "$(printf '\nshe hides it')")"
says "tell me something" "$(ask hear "The Two Lamps" "" "$(printf '\nwhy, question?')")"
says "I see it now" "$(ask hear "The Two Lamps" "" "$(printf '\nI don\x27t know')")"
says "1. Today" "$(ask tell "The Two Lamps" "" "")"
says '"then":{"action":"tell"' "$(ask tell "The Two Lamps" "" "")"
says '"then":{"action":"tell"' "$(ask tell "The Two Lamps" "" "")"
says "what should have gone otherwise" "$(ask tell "The Two Lamps" "" "")"
says "“The Two Lamps”" "$(ask tell "The Two Lamps" "" "")"

# The fate holds, then gives way.
says "The fate holds" "$(ask question "The Two Lamps" "" "I refuse this push")"
says "the thread is thin" "$(ask question "The Two Lamps" "" "I refuse this push again")"
says "Another fate opens" "$(ask question "The Two Lamps" "" "the second one")"
says "But this time" "$(ask tell "The Two Lamps" "" "")"
says "Then let's follow them" "$(ask question "The Two Lamps" "" "and then?")"
says "The fate gives way" "$(ask question "The Two Lamps" "" "What if he breaks the push?")"
says "Another fate opens" "$(ask bend "The Two Lamps" "" "What if he breaks the push?")"
for _ in 1 2 3 4 5; do says "" "$(ask tell "The Two Lamps" "" "")"; done
says "Then let's follow them" "$(ask question "The Two Lamps" "" "and then?")"
says "where he breaks the push" "$(ask open "The Two Lamps" "" "")"
says "the thread is thin" "$(ask question "The Two Lamps" "" "how could they avoid it?")"
says "tell me something" "$(ask question "The Two Lamps" "" "question: why?")"

# Paul's file, and the gods beneath his.
says '"then":{"action":"wake"' "$(ask import "" "" "$(cat tests/data/bread.json)")"
says "" "$(ask wake "" "" "")"
says "Trapped gas" "$(ask wake "" "" "")"
GAS=$(printf '%s' "$ANSWER" | python3 -I -c 'import json,sys; print(json.load(sys.stdin)["god"])')
says "" "$(ask wake "" "" "")"
says "Child: $GAS" "$(ask roots "" "$GAS" "")"
says "" "$(ask wake "" "" "")"
says "already here" "$(ask roots "" "$GAS" "")"
says "The Two Lamps (3)" "$(ask situation "" "" "A baker and a miller quarrel")"
says "I see it now" "$(ask foretell "The Two Lamps (3)" "" "")"

# Matthew's records become visions, and what they say of somebody is known in the next ones.
says "I see it now" "$(ask wonder Clara "" "$(printf '\nWill we speak again?')")"
says "1. Today" "$(ask tell Clara "" "")"
says "I see it now" "$(ask wonder Work "" "$(printf '\ngo on, tell me')")"
says "nothing changes" "$(ask wonder Work "" "$(printf '\nno')")"
says "Whose future" "$(ask import "" "" '{"records":[{"title":"Brenda","summary":"Your friend Brenda is moving.","characters":[{"name":"Brenda","known":["Brenda sold her piano."]}]}]}')"
says "Some of them I know already" "$(ask situation "" "" "Brenda and Steven quarrel")"
says "I see it now" "$(ask wonder Brenda "" "$(printf '\nyes')")"
says "john.json" "$(ask export "" "" "")"

leave
finish story
