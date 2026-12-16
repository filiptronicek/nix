{
  programs.codex = {
    enable = true;
    package = null; # Use the desktop app's bundled Codex.
    mutableSettings = true;

    # Keep model selection, plugins, MCP servers, and project trust app-managed.
    settings = {
      model_reasoning_effort = "medium";
      service_tier = "priority";
      features = {
        js_repl = false;
        memories = true;
      };
      memories = {
        generate_memories = true;
        use_memories = true;
      };
      desktop = {
        followUpQueueMode = "steer";
        conversationDetailMode = "STEPS_COMMANDS";
        ambient-suggestions-enabled = false;
        composerEnterBehavior = "cmdAlways";
        agent-usage-reset-enabled = true;
        enabled-reasoning-efforts = ["none" "minimal" "low" "medium" "high" "xhigh" "max" "ultra"];
        open-link-in-target-preference = "external-browser";
      };
    };
  };
}
