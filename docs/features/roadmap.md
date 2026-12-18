
Features Roadmap
================

__See also:__ [Out-of-scope Features](out-of-scope.md)
&middot; [Harness Comparison](harness_comparison.md)


* [ ] Detect project circumstances, e.g. OS, software versions, git situation.
* [ ] Assemble AI request (config, system prompt, initial message list)
      based on presets, circumstances, and user task.
* [ ] Iteratively submit AI requests until completion,
      adjusting for potential parameter changes.
  * [ ] Provide the AI with tool access:
    * (All tool access comes with appropriate restrictions to ensure safety,
      security, and frugality.)
    * [ ] Access to an ephemeral file workspace, where selected namespaces
          can refer to regular directories on the host OS.
          (Similar to tmpfs + bind mounts.)
    * [ ] Shell access into selected docker containers.
    * [ ] Request a markdown transcript of a website.
          (A rule-based filter will strip most clutter, at no AI token cost.)
    * [ ] Request file downloads from the open web.
    * [ ] Notifications to the user, e.g. for progress, alerts,
          or other reasons described in the user's task.
    * [ ] Self-reinvocation: The AI can split its task into smaller parts and
          then work on them with a smaller context window.
    * [ ] Scheduling tool: Have any tool run at a specified date/time.
          This tool is so mighty, [its usecase examples][schedule-usecases]
          need their own page.



  [schedule-usecases]: ../tools/schedule/usecase_examples.md





