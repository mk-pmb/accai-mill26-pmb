
Out-of-scope Features
=====================

<!-- Readers are expected to know `../glossary.md`. -->

Some features could be nice-to-have for many mill users,
but should be solved by independent projects.



When should a feature live somewhere else?
------------------------------------------

* By default. Every feature in the main mill project needs a good reason
  to be worth its maintenance effort.
  * Tiny features may get leeway as long as they stay tiny – but we all know
    they tend to grow, so have a plan for how to offload them.
    (See [config-password-source-pmb][npm-cfgpswdsrc] for how a tiny "save a
    password separate from config" feature grew to become a mighty password
    source adapter.)
* If its purpose can easily be generalized to be useful in other projects,
  keep it independent.

  [npm-cfgpswdsrc]: https://www.npmjs.com/package/config-password-source-pmb



Dynamic config / circumstance detection
---------------------------------------

The mill has many features to adjust config to circumstances,
and most of the local config is done via bash scripts,
so hooking in any external script or tool should be easy already.
Which means a lot of detection can be offloaded to third-party detectors.
If you need another kind of adapter or interface to better connect those,
that itself is in mill scope.


### Make a berry token conditional on website content

There may be situations where you want some berry tokens to be used only
if certain conditions are met which can be checked on a website.

<details><summary>Example usecases:</summary>

* Your berry sharing pool still considers that berry as on duty for your mill.
* The staff page of some organisation still lists the team members you expect.
  With new staff, your strategy for interacting with them, and thus your mill
  tasks, may need a review.
* API specs are at a known-good version: Your mill won't waste API quota on
  requests that the server only partially understands.
* AC terms of service still are the known-good version for which your data
  privacy advisor said it's safe to submit your restricted data.

</details>

<details><summary>In those cases, you may want a tool that…</summary>

* keeps cached local copies of those websites,
* refreshes them if stale,
* with a grace period for intermittent refresh failures,
* warns you about refresh failures if some copies have become too stale,
* and disables affected berry tokens if some copies have expired or no longer
  match the expectations.

</details>

__Verdict:__
Easy to generalize to other kinds of services with other kinds of credentials.
Useful for any bot, not just a mill.



















<!-- The best footer separator GitHub is willing to render for us: -->

&nbsp;

&nbsp;

&nbsp;

-----

(More entries will be added when they arise.)
