-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.registerPromptsTriggerActions
-- Decompile time: 1.12 ms

local Parent = (script:FindFirstAncestor("ServerTriggeredModals")).Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

return function() -- Line: 13; upvalues: SduiActionType (val), getSduiActionHandlerRegistry (val)
    local v1 = {}
    v1[SduiActionType.FetchPrompts] = {
        skipUnifiedLogging = true,
        lazyHandler = function() -- Line: 16
            return require(script.Parent.SduiFetchPromptsAction).handler
        end,
    }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(v1)
end