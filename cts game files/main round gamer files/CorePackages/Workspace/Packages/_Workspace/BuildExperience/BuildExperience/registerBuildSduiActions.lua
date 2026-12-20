-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.registerBuildSduiActions
-- Decompile time: 0.77 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

return function()
    -- Line: 11
    -- upvalues: SduiActionType (val), BuildExperience (val), getSduiActionHandlerRegistry (val)
    local v1 = {}
    v1[SduiActionType.OpenBuildChatWithPrompt] = {
        lazyHandler = function() -- Line: 14; upvalues: BuildExperience (upval)
            return require(BuildExperience.Inspiration.SduiOpenBuildChatWithPromptAction)
        end,
    }
    v1[SduiActionType.OpenBuildInspirationSeeMore] = {
        lazyHandler = function() -- Line: 19; upvalues: BuildExperience (upval)
            return require(BuildExperience.Inspiration.SduiOpenBuildInspirationSeeMoreAction)
        end,
    }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(v1)
end