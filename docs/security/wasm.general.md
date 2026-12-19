
__Required prior knowledge:__ [General security readme](README.md)

__See also:__ [WASM in the accai web UI](wasm.web-ui.md)



WebAssembly (WASM) security in general
======================================

The scary crypto miner days
---------------------------

When [WebAssembly](https://en.wikipedia.org/wiki/WebAssembly) (WASM)
was new, it soon became notorious for enabling crypto-mining in web browsers:
The near-native performance enabled by WASM made this kind of website visitor
abuse even more lucrative, so crooks had even more motivation to deploy such
attacks.
As a result, many security-conscious users disabled WASM in their browser,
because it seemed to be a useless risk.
(Many crypto-miners had pure JS fallbacks, but most news blamed WASM.)



Has the situation changed since?
--------------------------------

The [security model](https://webassembly.org/docs/security/) guarantees
safely allocated, bounds-checked linear memory and
unavailability of unmanaged host memory access.
Both isolations still hold today. WASM was never meant to shield against
timing attacks though, and can actually improve them (see below).
Most browser vendors and runtimes have added independent shields to also
mitigate these problems.

The major news is that use cases have evolved – both benign and hostile,
and some focus on exactly the aspects not covered by the WASM security model.



WASM attack vectors
-------------------

From what I found on the web, there are several attack vectors,
of varied severity:

* Websites that had permission to run JS on your CPU, actually did it.
  There are so many good reasons to install NoScript or similar execution
  policy addons, that anyone who cares, probably already has their favorite
  defenses in place. If you allow JS for a website, or visit a site that
  already is trusted, and suddenly your CPU fans try to achieve liftoff,
  you know the culprit, and can accommodate.
  * Websites with intense background activities may actually become _less_
    CPU hungry once you allow WASM, because they can now work more efficiently.

* Attacks against the JIT compiler:
  A lot of the vulnerabilities were shared between WASM and regular JS,
  but there were some that could only be exploited via WASM.

* Timing attacks:
  WASM's predictable control flow paths, and the absence of unpredictable
  garbage collector interference, gave more reliable timing.
  Nowadays WASM _does_ have _optional_ GC, so the latter part may be allayed,
  but near-real-time performance still is the top goal for WASM.
  Many use cases can profit from that, and that includes timing attacks:
  The ability to observe your browser's behavior at high timing accuracy may
  allow an attacker to make better guesses about your computer's other
  activities with fewer measurements.
  Those activities usually depend on what data is being processed,
  and thus allow going the next step: making good guesses about your data.
  If that data should stay secret, it's a problem.
  Most vendors have synthetically reduced timer accuracy to allay this,
  but the structural core conflict remains:
  Better performance = better timing attacks.

* Side channel attacks and covert channels:
  This is the counterpart to the timing attack. Rather than predict other
  activities' data, an attacker can use precise timing to send behavior signals
  that some other application (or website) can secretly listen to via the
  timing attack vector described above. If an attacker can make both parts work
  together, they can transfer data between websites or applications without
  your knowledge or consent. The better the timing on the sender side becomes,
  the easier it is for the receiver to understand what was sent.
  * A subclass of this, made famous by the Spectre attack, is observing timing
    differences that occur due to speculative execution, where a CPU starts
    working on something before it knows if that task will become relevant.

* Obfuscation and evasion.
  Since WASM ships as (potentially binary) bytecode, some automated security
  detectors will have a harder time understanding what that piece of software
  is trying to do.
  Malware that would have been easy to spot with just JS obfuscation, may pass
  your guards when wearing a WASM cloak.
  * With more and more legitimate software choosing to use WASM as their
    delivery format, i.e. more software wearing such a cloak, it becomes
    even easier for malware to sneak in.

* Supply chain risks:
  Technically not a separate attack vector, but since all the risks also
  apply to the supply chain, they may hit indirectly.

* Hostile interaction between WASM modules:
  The host sandbox is divided into runspaces. It protects the runspaces from
  each other, and protects the host from all of them. Modules in the same
  runspace may have much weaker protection from each other, if at all.








<!-- Not really a footer, more of an appendix, still deserves a spacer. -->

&nbsp;

&nbsp;



Where to find updates
---------------------

* https://webassembly.org/
* [wasi.dev](https://wasi.dev/): WASI = WebAssembly System Interface
  = browser-less WASM
* [Wikipedia: WebAssembly § Security considerations][wp-en-wasm-sec]
* [MDN: WebAssembly](https://developer.mozilla.org/en-US/docs/WebAssembly)
* Web security companies: Eager to keep up, but with the obvious bias towards
  scaring you into buying their defenses.

  [wp-en-wasm-sec]: https://en.wikipedia.org/wiki/WebAssembly#Security_considerations









