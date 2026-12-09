
CLEx (Chat Log Export)
======================

In the vanilla accai web frontend, when you export a conversation as JSON,
the file currently (2026-12-04) does not have a reliable internal file format
identifier or version. Thus, to prepare for future changes to that format,
we need to establish our own naming strategy.

Even if accai adds format info, it's still a research project and inherently experimental, so an additional redundant safeguard layer will be worthwhile.



Naming strategy
---------------

"clex" + two-digit year + two-digit month.

I don't have dates on my early CLEx samples, so we'll just start our file
format evolution timeline when [I](https://github.com/mk-pmb) got my first
SAIA token, which was in November 2026.
That means the first CLEx version the mill will support is __`clex2611`__.







