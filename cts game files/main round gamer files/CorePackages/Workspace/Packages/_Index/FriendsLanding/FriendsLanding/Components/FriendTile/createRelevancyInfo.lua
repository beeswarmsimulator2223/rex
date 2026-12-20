-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendTile.createRelevancyInfo
-- Decompile time: 2.04 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local UIBlox = dependencies.UIBlox
local isUserInGame = require(FriendsLanding.Friends.isUserInGame)
local getCorrectUserPresence = require(FriendsLanding.Friends.getCorrectUserPresence)
local NotLocalizedStrings = require(FriendsLanding.Enums.NotLocalizedStrings)
local Images = UIBlox.App.ImageSet.Images
local PresenceType = dependencies.RoduxPresence.Enums.PresenceType
local u30 = UDim2.fromOffset(12, 12)

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 14
    -- upvalues: getCorrectUserPresence (val), Images (val), PresenceType (val), u30 (val), isUserInGame (val)
    -- upvalues: NotLocalizedStrings (val)
    -- types: a2: string, a3: string?, a6: number, a7: boolean?, a9: string?, a10: boolean?
    local v1 = {}
    local v2 = getCorrectUserPresence(a1)
    local v3 = a3 and Images[a3] or nil
    v1.icon = v3

    if v2 == PresenceType.Online then
        if not a10 then
            v1.iconSize = u30
        end

        v1.iconColor = a5.OnlineStatus.Color
        v1.iconTransparency = a5.OnlineStatus.Transparency
    end

    if a1.isDeleted then
        v1.text = a9
    elseif isUserInGame(a1) then
        v1.text = a1.lastLocation
    elseif a1.userPresenceType ~= PresenceType.InStudio then
        v1.text = a2
    elseif not a1.lastLocation or a1.lastLocation == "" then
        v3 = a7 and NotLocalizedStrings.StudioPresenceTextLuobu.rawValue()
            or NotLocalizedStrings.StudioPresenceTextGlobal.rawValue()
        v1.text = v3
    else
        v1.text = a1.lastLocation
    end

    if not a10 and a8 then
        local CaptionHeader = isUserInGame(a1) and a8.CaptionHeader or a8.CaptionBody
        v1.fontStyle = CaptionHeader
    end

    return v1
end