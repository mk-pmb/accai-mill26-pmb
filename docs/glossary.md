
Glossary
========


Açaí metaphor
-------------

Based on the [açaí palm](https://en.wikipedia.org/wiki/Acai_palm).


#### accai

This project's acronym for the
[☁️ Academic Cloud](https://www.academiccloud.de/) &rarr;
[💬 Chat AI](https://chat-ai.academiccloud.de/).

_Pronunciation:_ /&#x02C8;ak.a&#x026A;/ — neither "cloud" nor "chat"
can justify a cedilla, so without it, "cc" becomes a "k" sound.


#### berry token

Your [bearer token](https://datatracker.ietf.org/doc/html/rfc6750)
to present to accai. Usually that is your SAIA key.


#### mill

This project's main tool. Bring your berry tokens and have the mill make pulp.


#### pulp

A markdown-based file format used to store and/or start AI conversations.
See [`filefmt/pulp.md`](filefmt/pulp.md) for details.


#### [seed round](tools/seed_round.md)

Initial synthetic messages inserted into a conversation.



Non-açaí terms
--------------

#### CLEx (Chat Log Export)

A file format used in the vanilla accai web frontend to export conversations
as JSON.
See [`filefmt/clex.md`](filefmt/clex.md) for details.


#### task metadata namespace

A virtual directory (named in the system message, usually `/.ai.`) where
the AI can (re-)read instructions, tool definitions etc. in case it needs to.
Might be useful once we encounter cases of exceeded context window, or if the
task can somehow make use of file operations on (parts of) those files.


#### todo prose

A virtual file in the task metadata namespace that tells the AI what to do in
this mill run. When a mill run is started based a text file as input, its text.
If started from a pulp file, the first user message in it.
If started from self-reinvocation, whatever the AI wrote for its future self.













