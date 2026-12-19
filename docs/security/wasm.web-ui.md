
Required prior knowledge: [General security readme](README.md)
\+ [WASM security in general](wasm.general.md)



WASM in the accai web UI
========================


Should I allow WASM in the web UI?
----------------------------------

The web UI uses WASM for many rendering plugins, and for the JS sandbox.
WASM thus is relevant both for efficiently working with the web UI,
and to decide when to prefer the web UI over the mill.

* If the browser itself works as expected, enabling WASM should not give a
  webpage any privileges it couldn't have with just regular JS.
  All the caveats from the general WASM security notes still apply.

* Having the JS sandbox available in the UI can offload tasks to your browser
  that would otherwise cost lots of LLM tokens.
  Example: The mass-export files skill from the
  [drop-in goodies](https://github.com/mk-pmb/accai-chatui-drop-in-goodies).

* Some of the UI features strictly require WASM, so if you want to compare
  their behavior with the mill, you'll need to enable it there, at least
  temporarily.

* For tasks that need a JS sandbox, WASM security is a crucial criterion for
  whether you prefer to run that task in your browser or (via the mill)
  in node.js in docker.

If the accai web UI is your only use case for WASM,
it could be a good compromise to have a separate browser profile where
NoScript allows WASM for trusted sites.




