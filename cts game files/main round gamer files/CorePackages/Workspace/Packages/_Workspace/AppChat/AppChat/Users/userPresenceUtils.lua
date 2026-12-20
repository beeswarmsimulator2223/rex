-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Users.userPresenceUtils
-- Decompile time: 4.29 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)
local PresenceType_2 = require(AppChat.Http.RoduxPresence).Enums.PresenceType
local v1 = require(Parent.UIBlox).App.ImageSet.Images["component_assets/circle_25"]
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local v2 = {
    [PresenceType_2.Offline] = "Common.Presence.Label.Offline",
    [PresenceType_2.Online] = "Common.Presence.Label.Online",
    [PresenceType_2.InGame] = "",
    [PresenceType_2.InStudio] = "",
}
local v3 = {
    [PresenceType_2.Offline] = "",
    [PresenceType_2.Online] = v1,
    [PresenceType_2.InGame] = v1,
    [PresenceType_2.InStudio] = v1,
}
local u40 = {
    Offline = "Common.Presence.Label.Offline",
    Online = "Common.Presence.Label.Online",
    InGame = "",
    InStudio = "",
}
local u41 = {Offline = "", Online = v1, InGame = v1, InStudio = v1}

return {
    getUserDisplayPresence = function(a1, a2) -- Line: 61; upvalues: u40 (val), PresenceType (val), u41 (val); types: a2: boolean?
        if not a1 then
            return {text = ""}
        end

        if a2 then
            return {text = u40[PresenceType.Online], image = u41[PresenceType.Online]}
        end

        local v1 = {}
        local userPresenceType = a1.userPresenceType
        local lastLocation = a1.lastLocation
        v1.text = if userPresenceType ~= PresenceType.Offline then
            if userPresenceType ~= PresenceType.Online then
                if userPresenceType == PresenceType.InGame then
                    if not lastLocation then
                        u40[PresenceType.Online]
                    else
                        if lastLocation == "" then
                            u40[PresenceType.Online]
                        else
                            tostring(lastLocation)
                else
                    if userPresenceType ~= PresenceType.InStudio then
                        ""
                    else
                        if not lastLocation then
                            u40[PresenceType.Online]
                        else
                            if lastLocation == "" then
                                u40[PresenceType.Online]
                            else
                                tostring(lastLocation)
            else
                u40[PresenceType.Online]
        else
            u40[PresenceType.Offline]
        v1.image = u41[a1.userPresenceType]

        return v1
    end,
    getUserPresenceText = function(a1) -- Line: 42; upvalues: PresenceType (val), u40 (val)
        local userPresenceType = a1.userPresenceType
        local lastLocation = a1.lastLocation

        if userPresenceType == PresenceType.Offline then
            return u40[PresenceType.Offline]
        end

        if userPresenceType == PresenceType.Online then
            return u40[PresenceType.Online]
        end

        if userPresenceType ~= PresenceType.InGame and userPresenceType ~= PresenceType.InStudio then
            return ""
        end

        if lastLocation and lastLocation ~= "" then
            return (tostring(lastLocation))
        end

        return u40[PresenceType.Online]
    end,
    userPresenceImage = v3,
    userPresenceText = v2,
    storePresenceImage = u41,
    storePresenceText = u40,
}