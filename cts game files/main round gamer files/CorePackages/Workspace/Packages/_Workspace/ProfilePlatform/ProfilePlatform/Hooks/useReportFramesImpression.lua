-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useReportFramesImpression
-- Decompile time: 1.66 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local ServerTriggeredModals = require(Parent.ServerTriggeredModals)
local reportPromptImpression = ServerTriggeredModals.reportPromptImpression
local fetchPrompts = ServerTriggeredModals.fetchPrompts
local createProfileCompletionPromptsConfig = require(Parent.ProfilePlatformCommon).Utils.createProfileCompletionPromptsConfig
local fetchFramesPromptId = require(ProfilePlatform.Hooks.fetchFramesPromptId)
local u28 = game:DefineFastString("ProfileFramesUpsellPromptType", "ProfileFramesUpsell")

return function()
    -- Line: 15
    -- upvalues: React (val), reportPromptImpression (val), fetchFramesPromptId (val), u28 (val), fetchPrompts (val)
    -- upvalues: createProfileCompletionPromptsConfig (val)
    React.useEffect(
        function()
            -- Line: 16
            -- upvalues: reportPromptImpression (upval), fetchFramesPromptId (upval), u28 (upval), fetchPrompts (upval)
            -- upvalues: createProfileCompletionPromptsConfig (upval)
            if reportPromptImpression then
                (((fetchFramesPromptId()):andThen(function(a1)
                    -- Line: 19
                    -- upvalues: reportPromptImpression (upval), u28 (upval)
                    return reportPromptImpression(u28, a1)
                end)):andThen(function()
                    -- Line: 22
                    -- upvalues: fetchPrompts (upval), createProfileCompletionPromptsConfig (upval)
                    fetchPrompts(createProfileCompletionPromptsConfig(), true)
                end)):catch(function() -- Line: 25
                end)
            end
        end,
        {}
    )
end