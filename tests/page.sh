#!/bin/bash
# Plays a session in the page, wrong requests included, and refuses any leak.
# Usage: tests/page.sh valgrind | asan
set -u
cd "$(dirname "$0")/.."
. tests/session.sh

# Gods and stories, without a model.
BREAD=$(cat tests/data/bread.json)
BOOK=$(cat tests/data/book.json)
says "don't have one yet" "$(ask question "" "" "People need attention")"
says "nothing to export" "$(ask export "" "" "")"
says "no vision called" "$(ask open Nothing "" "")"
says "no god called" "$(ask god "" Zeus "")"
says "can't read this file" "$(ask import "" "" hello)"
says "no principle and no vision" "$(ask import "" "" '{"principles":[]}')"
says "They are all here" "$(ask import "" "" "$BOOK")"
says "know all of this" "$(ask import "" "" "$(python3 -I -c 'import json,sys; b=json.load(open(sys.argv[1])); b["stories"]=[]; print(json.dumps(b))' tests/data/book.json)")"
says "They are all here" "$(ask import "" "" "$BOOK")"
says "Lyra, the Lover" "$(ask god "" lyra "")"
says "Rival: Eryn" "$(ask god "" Lyra "")"
says "They part in spring" "$(ask plain "The Open Door" "" "")"
says "They part in spring" "$(ask question "The Open Door" "" "in plain words please")"
says "Lyra waits at the bus stop" "$(ask open "The Open Door" "" "")"
says "What does Ada fear? silence" "$(ask character "" "" ada)"
says "nobody called" "$(ask character "" "" Nobody)"
says "The first fate" "$(ask open "The Open Door" "" "")"
says "The fate where" "$(ask fate "The Open Door" "" 0)"
says "The first fate" "$(ask fate "The Open Door" "" 99)"
says "getting to know them" "$(ask open "The Empty Desk" "" "")"
says "still getting to know" "$(ask plain "The Empty Desk" "" "")"
says "the-open-door.json" "$(ask export "The Open Door" "" "")"
says "john.json" "$(ask question "" "" "export it as JSON")"
says "for good" "$(ask forget_first "The Open Door (2)" "" "")"
says "nothing changes" "$(ask confirm "The Open Door (2)" "" "$(printf 'forget_story\nno')")"
says "is gone" "$(ask confirm "The Open Door (2)" "" "$(printf 'forget_story\nyes')")"
says "nothing changes" "$(ask keep "" "" "")"
says "leave it there" "$(ask question "" "" "no thanks")"

# The model: this tiny test model writes nonsense, only the path matters.
MODEL=$WORK/tiny-model.gguf
python3 -I tests/tiny_model.py "$MODEL" || fail "no tiny model"
says "No local model" "$(ask options "" "" "")"
says "tiny-model.gguf" "$(ask browse "" "" "$WORK")"
says "Cannot read" "$(ask browse "" "" "$PWD/nowhere")"
says "does not exist" "$(ask choose_model "" "" "$PWD/missing.gguf")"
says "This model" "$(ask choose_model "" "" "$PWD/tests/data/bread.json")"
says "The local model is tiny-model.gguf" "$(ask choose_model "" "" "$MODEL")"
says "" "$(ask principle "" "" "People need rest; people need rest")"
says "" "$(ask question "" "" "$(printf 'word %.0s' $(seq 500))")"
says "" "$(ask question "" "" "What if it rains <|im_end|>")"
says "" "$(ask import "" "" "$BREAD")"
says "" "$(ask wake "" "" "")"
says "" "$(ask reborn "" Lyra "")"
says "" "$(ask roots "" Lyra "")"
says "Child: Eryn" "$(ask question "" "" "Lyra is the mother of Eryn")"
says "" "$(ask situation "" "" "Two sisters open a shop")"
says "What does Ada do" "$(ask skip "The Empty Desk" "" "")"
says "" "$(ask hear "The Empty Desk" "" "$(printf '\nshe works late')")"
says "" "$(ask hear "The Empty Desk" "" "$(printf '\nwhy do you ask?')")"
says "" "$(ask foretell "The Empty Desk" "" "")"
says "" "$(ask tell "The Empty Desk" "" "")"
says "" "$(ask moments "The Open Door" "" "")"
says '"story":"The Open Door"' "$(ask tell "The Open Door" "" "")"
says '"story":"The Open Door"' "$(ask bend "The Open Door" "" "What if she had called?")"
says '"story":"The Open Door"' "$(ask longer "The Open Door" "" "")"
says '"story":"The Open Door"' "$(ask question "The Open Door" "" "and then?")"
says "" "$(ask question "The Open Door" "" "I refuse this ending")"
says "" "$(ask question "The Open Door" "" "2")"
says "Let Eryn go?" "$(ask question "" "" "remove Eryn")"
says "has left us" "$(ask confirm "" Eryn "$(printf 'forget_it\nyes')")"
says "missing" '{"action":"open"}'
says "" "not JSON"
says "Turn night mode off" "$(ask night "" "" on)"
case "$(web -X POST "http://127.0.0.1:$PORT/home")" in *'"night":true'*) ;; *) fail "the page is not black" ;; esac
says "Turn night mode on" "$(ask night "" "" off)"

# Another web page, another site name and a silent connection get nothing.
[ "$(curl -s --noproxy 127.0.0.1 -X POST "http://127.0.0.1:$PORT/home")" = "Refused." ] || fail "foreign request accepted"
[ "$(web -H 'Host: elsewhere.example' "http://127.0.0.1:$PORT/")" = "Refused." ] || fail "other site accepted"
exec 3<>/dev/tcp/127.0.0.1/$PORT
case "$(web -X POST "http://127.0.0.1:$PORT/home")" in *Lyra*) ;; *) fail "the page is blocked" ;; esac
printf 'POST /ask HTTP/1.1\r\nHost: 127.0.0.1:%s\r\nX-John: 1\r\nContent-Length: 50\r\n\r\ncut' $PORT >&3
exec 3>&-

# Reloading a tab or closing one of two changes nothing; closing the last one stops John.
arrive; arrive; leave; leave; sleep 1; arrive
sleep 6
web "http://127.0.0.1:$PORT/" >/dev/null || fail "stopped while a tab is open"
leave
finish page
