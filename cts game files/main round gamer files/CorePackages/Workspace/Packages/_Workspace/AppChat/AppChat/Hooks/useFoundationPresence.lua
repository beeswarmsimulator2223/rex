-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useFoundationPresence
-- Decompile time: 4.12 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(AppChat.types)

local DataHydration = require(Parent.DataHydration)
local useGetPresenceByUserId = (require(Parent.FriendsCommon)).Hooks.useGetPresenceByUserId
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local u28 = {InGame = "Active", Online = "Active", InStudio = "Active", Offline = "None"}
local u29 = {
    InGame = "ingameStatusLabel",
    Online = "onlinePresenceText",
    InStudio = "studioStatusLabel",
    Offline = "offlinePresenceText",
}
local u30 = {
    offlinePresenceText = "Common.Presence.Label.Offline",
    onlinePresenceText = "Common.Presence.Label.Online",
    studioStatusLabel = "Common.Presence.Label.RobloxStudio",
    ingameStatusLabel = "Common.Presence.Label.InExperience",
}

return function(a1)
    -- Line: 42
    -- upvalues: useLocalization (val), u30 (val), React (val), useGetPresenceByUserId (val), PresenceType (val)
    -- upvalues: u29 (val), u28 (val)
    -- types: a1: string
    local u3 = useLocalization(u30)
    local u7, u8 = React.useBinding(u3.offlinePresenceText)
    local None, None_2 = React.useState("None")
    local u16 = useGetPresenceByUserId(a1)
    local v1 = {u16, u3}

    React.useEffect(
        function()
            -- Line: 50
            -- upvalues: u3 (val), PresenceType (upval), u16 (val), u29 (upval), None_2 (val), u28 (upval), u8 (val)
            local offlinePresenceText = u3.offlinePresenceText
            local Offline = PresenceType.Offline

            if u16 then
                Offline = u16.userPresenceType
                local lastLocation = u16.lastLocation
                offlinePresenceText = u3[u29[Offline]]

                if Offline == PresenceType.InGame and lastLocation and lastLocation ~= "" then
                    offlinePresenceText = lastLocation
                end
            end

            None_2(u28[Offline] or "None")
            u8(offlinePresenceText)
        end,
        v1
    )

    return React.useMemo(
        function() -- Line: 69; upvalues: None (val), u7 (val)
            return {presence = None, presenceText = u7}
        end,
        {None, u7}
    )
end