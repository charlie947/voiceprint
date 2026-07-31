# voices/

One folder per person. Yours goes here.

```
voices/
  you/
    talk-01.txt        transcripts of you speaking
    talk-02.txt
    profile.json       written by bin/profile.py
    profile.md
```

Build it:

```
bin/transcribe.sh you ../recordings/
python3 bin/profile.py you
```

`profile.py` needs at least 2 transcripts, and wants 5,000+ words for stable
numbers. `voices/example/` holds a single transcript, which is enough to
demonstrate `trace.py` but not enough to build a profile from.
