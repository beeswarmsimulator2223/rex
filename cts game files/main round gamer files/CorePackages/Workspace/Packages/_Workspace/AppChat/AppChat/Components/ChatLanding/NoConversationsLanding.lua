-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.NoConversationsLanding
-- Decompile time: 3.41 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local u21 = {}
u21.friends = {
    icon = "rbxasset://textures/ui/LuaChat/icons/ic-friends.png",
    cta = "Feature.SettingsHub.Label.NoFriendsScreen",
    copy = if not GetFFlagIsSquadEnabled() then
        "Feature.Chat.Message.MakeConnectionsToChat"
    else
        "Feature.Chat.Message.MakeFriendsToParty",
}
u21.regional = {
    icon = "icons/status/oof_xlarge",
    copy = if not GetFFlagIsSquadEnabled() then
        "Feature.Chat.Message.ChatUnavailableRegion"
    else
        "Feature.Chat.Message.PartyUnavailableRegion",
}
u21.privacy = {
    icon = "rbxasset://textures/ui/LuaChat/icons/ic-friends.png",
    cta = "Feature.Chat.Label.PrivacySettings",
    copy = if not GetFFlagIsSquadEnabled() then
        "Feature.Chat.Message.EnableChat.FriendsRename"
    else
        "Feature.Chat.Message.EnableParty.FriendsRename",
}
u21.thirdParty = {
    icon = "rbxasset://textures/ui/LuaChat/icons/ic-friends.png",
    copy = "Feature.Chat.Message.ChatIsDisabledByPrivacySetting",
}
u21.fallback = {icon = "icons/status/oof_xlarge", copy = "CommonUI.Messages.Response.PageError"}

local function getEmptyStateFromProps(a1) -- Line: 63; types: a1: table
    if a1.chatEnabled then
        return "friends"
    end

    if not a1.globalRulesEnabled then
        return "regional"
    end

    if not a1.privacySettingsEnabled then
        return "privacy"
    end

    if not a1.thirdPartyPrivacySettingsEnabled then
        return "thirdParty"
    end

    return "fallback"
end

return function(a1)
    -- Line: 78
    -- upvalues: u21 (val), useLocalization (val), React (val), Foundation (val)
    -- types: a1: table
    local u9 = if not a1.chatEnabled then
        if a1.globalRulesEnabled then
            if a1.privacySettingsEnabled then
                if a1.thirdPartyPrivacySettingsEnabled then "fallback" else "thirdParty"
            else
                "privacy"
        else
            "regional"
    else
        "friends"
    local v1 = u21[u9]
    local v2 = v1.cta ~= nil

    if u9 ~= "friends" then
        if u9 == "privacy" and not a1.canNavigateToPrivacySettings then
            v2 = false
        end
    elseif not a1.canNavigateToAddFriends or u9 == "privacy" and not a1.canNavigateToPrivacySettings then
        v2 = false
    end

    local v3 = useLocalization({callToAction = v1.cta or "Feature.Chat.Label.PrivacySettings", copy = v1.copy})
    local useEffect = React.useEffect
    local v4 = {a1.fireRenderEvent, u9}

    useEffect(
        function() -- Line: 93; upvalues: a1 (val), u9 (val)
            if a1.fireRenderEvent then
                a1.fireRenderEvent(u9)
            end
        end,
        v4
    )

    return React.createElement(
        Foundation.Empty,
        {
            icon = {size = "XLarge", name = v1.icon},
            text = v3.copy,
            button = if not v2 then
                nil
            else
                {
                    icon = "icons/navigation/externallink_medium",
                    text = v3.callToAction,
                    onActivated = function() -- Line: 109; upvalues: a1 (val), u9 (val)
                        a1.onCallToAction(u9)
                    end,
                },
        }
    )
end