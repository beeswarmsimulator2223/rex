-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PromptsServerDrivenUi.PromptsServerDrivenUi.Impressions.registerPromptsImpressions
-- Decompile time: 0.65 ms

local PromptsServerDrivenUi = script:FindFirstAncestor("PromptsServerDrivenUi")
local Parent = PromptsServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiImpressionEventType = SduiCoreSystem.SduiImpressionEventType
local getSduiImpressionHandlerRegistry = SduiCoreSystem.getSduiImpressionHandlerRegistry

return function()
    -- Line: 11
    -- upvalues: SduiImpressionEventType (val), PromptsServerDrivenUi (val), getSduiImpressionHandlerRegistry (val)
    local v1 = {}
    v1[SduiImpressionEventType.promptImpressions] = {
        skipItemImpressionsLog = false,
        lazyHandler = function() -- Line: 14; upvalues: PromptsServerDrivenUi (upval)
            return require(PromptsServerDrivenUi.Impressions.SduiPromptImpressionsHandler)
        end,
    }

    getSduiImpressionHandlerRegistry().registerImpressionHandlerConfigs(v1)
end