-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.SduiOpenProfileFramesEditorAction
-- Decompile time: 3.36 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local getBooleanParam = require(Parent.SduiCoreSystem).SduiActionParams.getBooleanParam
local ServerTriggeredModals = require(Parent.ServerTriggeredModals)
local reportPromptImpression = ServerTriggeredModals.reportPromptImpression
local fetchPrompts = ServerTriggeredModals.fetchPrompts
local createProfileCompletionPromptsConfig = require(Parent.ProfilePlatformCommon).Utils.createProfileCompletionPromptsConfig
local FFlagSduiOpenProfileFramesEditorSkipImpression = require(SocialServerDrivenUi.Flags.FFlagSduiOpenProfileFramesEditorSkipImpression)
local u30 = game:DefineFastString("ProfileFramesEditorScreen", "EditProfileImageProfilePlatform")
local u36 = game:DefineFastString("ProfileFramesUpsellPromptType", "ProfileFramesUpsell")

return function(a1, a2, a3, a4)
    -- Line: 24
    -- upvalues: FFlagSduiOpenProfileFramesEditorSkipImpression (val), getBooleanParam (val)
    -- upvalues: reportPromptImpression (val), u36 (val), fetchPrompts (val), createProfileCompletionPromptsConfig (val)
    -- upvalues: u30 (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil
    local promptId = if not actionParams then nil else actionParams.promptId
    local v1 = FFlagSduiOpenProfileFramesEditorSkipImpression

    if v1 then
        v1 = false

        if actionParams ~= nil then
            v1 = getBooleanParam(actionParams, "skipPromptImpression", false)
        end
    end

    if reportPromptImpression and not v1 then
        ((reportPromptImpression(u36, promptId)):andThen(function()
            -- Line: 40
            -- upvalues: fetchPrompts (upval), createProfileCompletionPromptsConfig (upval)
            fetchPrompts(createProfileCompletionPromptsConfig(), true)
        end)):catch(function() -- Line: 43
        end)
    end

    a3.dependencies.getNavigation().navigate(
        u30,
        {mode = "framesOnly"}
    )
end