
accai-gitbundler2610-pmb
========================

On 2026-12-09, the `accai-gitbundler2610-pmb` project was renamed to
`accai-mill26-pmb` because the old bundling approach became deprecated
before it even was implemented.
The old readme described the bundling approach as:



Prior work
----------

* In theory, the best way to share a git repo (or any files) with
  an LLM is via MCP ([Model Context Protocol][wp-mcp]).
* My current attempt to do so is
  [research-ai-mcp2605-pmb](https://github.com/mk-pmb/research-ai-mcp2605-pmb/)
  but it's currently stalled, waiting for another project I have to build first.
* An imperfect stopgap was to use [`git-export-repo-as-markdown`][git-repo2md]
  but since it uses markdown as the packaging format, there are limitations on
  properly encoding markdown files and HTML files.

  [wp-mcp]: https://en.wikipedia.org/wiki/Model_Context_Protocol
  [git-repo2md]: https://github.com/mk-pmb/git-util-pmb/blob/master/git-export-repo-as-markdown.sh



The new approach used here
--------------------------

_(This chapter describes the outdated bundling approach.)_

With the old approach, I have to:

* Start a new conversation,
* upload the bundled file,
* copy¹ my prompt,
* verify/select the model,
* then copy my system prompt.

I think I can do better: Embrace the persona approach and enhance it with
not just [YAML capability](https://github.com/gwdg/chat-ai-personas/issues/21)
but also local file system access.

How? By using the "Import Chat" feature. I had totally underestimated its
flexibility. With the exact same effort as the file upload step would require,
it can do all of the above steps.


&nbsp;

<small>
(¹ Always pre-type your prompt in a text editor: It avoids the risk of wasting
energy on accidental submit, and the risk of unexpected session expiration.
With the UI as of 2026-10-10, auto-logout disrupts the workflow very harshly.)
</small>



Usage
-----

_(This chapter describes the outdated bundling approach.)_

* In your git repo, run: `accai-gitbundler2610-pmb >~/tmp.accai.json`
* In accai, click "Import Chat" and select the file.
* Type or refine your prompt.
* Submit.



Why the bundling approach became outdated
-----------------------------------------

In early December 2026, [accai](../glossary.md#term-accai)
released their file workspace feature.
Even that eraly version already had git cloning capabilities for small repos.
File access into that workspace is done via tool calls, allowing for on-demand
access to files, which in some cases can be much more token-efficient than
dumping a large bundle into the model's context window.

The file workspace feature also provides examples of how to empower a model
to use tool calls for read/write file access and for running model-generated
code on those files. We can thus expand the scope of this project from a mere
bundler to a full AI harness.













