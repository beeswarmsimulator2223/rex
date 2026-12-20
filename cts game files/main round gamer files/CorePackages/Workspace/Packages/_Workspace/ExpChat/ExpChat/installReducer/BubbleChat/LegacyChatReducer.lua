-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.BubbleChat.LegacyChatReducer
-- Decompile time: 2.49 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local Actions = ExpChat.Actions
local LegacyBubbleChatEnabledChanged = require(Actions.LegacyBubbleChatEnabledChanged)
local LegacyBubbleChatSettingsChanged = require(Actions.LegacyBubbleChatSettingsChanged)
local LegacyDefaultSettings = require(script.Parent.LegacyDefaultSettings)
local createReducer = Rodux.createReducer
local v1 = {}

v1[LegacyBubbleChatEnabledChanged.name] = function(a1, a2) -- Line: 14; upvalues: Dictionary (val)
    return Dictionary.join(
        a1,
        {Enabled = a2.value}
    )
end

v1[LegacyBubbleChatSettingsChanged.name] = function(a1, a2)
    -- Line: 20
    -- upvalues: Dictionary (val), LegacyDefaultSettings (val)
    local chatSettings = a2.chatSettings

    if chatSettings.Transparency then
        chatSettings.BackgroundTransparency = chatSettings.Transparency
    end

    local v1 = Dictionary.join(LegacyDefaultSettings, chatSettings)

    if chatSettings and chatSettings.UserSpecificSettings then
        local v2

        for k, v in pairs(chatSettings.UserSpecificSettings) do
            v2 = Dictionary.copyDeep(LegacyDefaultSettings)

            if v.Transparency then
                v.BackgroundTransparency = v.Transparency
            end

            v2.UserSpecificSettings = nil
            v1.UserSpecificSettings[k] = (Dictionary.join(v2, v))
        end
    end

    return v1
end

return createReducer(LegacyDefaultSettings, v1)