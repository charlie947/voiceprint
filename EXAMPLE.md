# A worked example

Real numbers from the article this method was built on.

| | |
|---|---|
| Spoken | 881 words, 4 minutes 36 seconds |
| Finished article | 661 words |
| Survived the cut | 75% |
| Traceable to the recording | 100% |
| Detector verdict | 100% human |

The same video, written up by a model instead of cut down, scored **100% AI**.
Same source, same facts, same author. The only difference was who composed the
sentences.

---

## What the raw transcript looks like

Messy. That is correct. Do not clean this up before you start.

> So Anthropic just dropped Record a skill. And this is super powerful because
> instead of telling Claude exactly how you'd like to create your skills, you
> can build them by recording your screen instead. Previously this lived in the
> Claude for Chrome browser extension, but now you can access it right within
> Cowork on the Claude desktop app. Here's exactly how you can use it.

## What it looks like after cutting

> So Anthropic just dropped record a skill, and this is super powerful because
> instead of telling Claude exactly how you'd like to create your skills, you
> can build them by recording your screen instead.
>
> Previously this lived in the Claude for Chrome browser extension, but now you
> can access it right within Cowork on the Claude desktop app.

Note what changed. One sentence split into two paragraphs. "Here's exactly how
you can use it" cut, because a heading does that job now. Nothing rewritten.

That is the entire technique.

---

## What a failure looks like

If your output contains sentences like these, it has started writing for you:

> This is a meaningful shift in how skills get built, and it lowers the barrier
> considerably for anyone who has ever struggled to describe a process in words.

Fluent, on topic, and not in the transcript. Four sentences of that in a
600-word piece is roughly where the verdict flips.

---

## The threshold, measured

Same article, same recording, varying only how much the model composed:

| Your own words | Verdict |
|---|---|
| 100% | 100% human |
| 87.5% | 100% human |
| 71.7% | 58% human |
| 61.7% | 57% human |
| 13.5% | 100% AI |

It is a cliff, not a slope. Stay above 85% and you are fine. Below it, adding
more model text barely changes anything, because you have already crossed.
