-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.Denied.DeniedMetadata
-- Decompile time: 1.14 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
require(GenericChallenges.Types.ChallengeMetadata)

return {
    getPrompt = function(a1) -- Line: 20
        local promptUser = a1.promptUser
        local prompt = if typeof(promptUser) ~= "table" then nil else promptUser.prompt

        if typeof(prompt) == "string" then
            return prompt
        end

        return nil
    end,
    DeniedReason = {PromptUser = "DENIED_REASON_PROMPT_USER"},
    DeniedPrompt = {
        WasmGameJoinRedirect = "DENIED_PROMPT_WASM_GAME_JOIN_REDIRECT",
        WasmInExpDeny = "DENIED_PROMPT_WASM_IN_EXP_DENY",
    },
}