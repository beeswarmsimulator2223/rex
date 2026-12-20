-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PromptsServerDrivenUi.PromptsServerDrivenUi.Actions.setPromptDismissedInPageScope
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("PromptsServerDrivenUi")).Parent
local getSduiClientPageScope = require(Parent.SduiCoreSystem).getSduiClientPageScope

return function(a1, a2) -- Line: 8; upvalues: getSduiClientPageScope (val); types: a1: string, a2: string
    local v1 = getSduiClientPageScope(a1)
    local dismissedPromptTypes = v1.get("dismissedPromptTypes")
    local v2 = if typeof(dismissedPromptTypes) ~= "table" then
        {}
    else
        table.clone(dismissedPromptTypes)
    v2[a2] = true

    v1.set("dismissedPromptTypes", v2)
end