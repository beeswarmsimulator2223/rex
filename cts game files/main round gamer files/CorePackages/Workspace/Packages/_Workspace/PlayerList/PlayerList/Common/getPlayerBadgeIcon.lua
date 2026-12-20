-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.getPlayerBadgeIcon
-- Decompile time: 5.52 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local builderIcon = require(Parent_2.Common.builderIcon)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local FFlagHidePremiumIconography = SharedFlags.FFlagHidePremiumIconography
local u13 = {}
u13[Enum.FriendStatus.Friend] = (builderIcon("two-people", "Filled"))
u13[Enum.FriendStatus.FriendRequestReceived] = (builderIcon("person-clock", "Filled"))
local u26 = builderIcon("circle-slash")
local u30 = builderIcon("hammer-code", "Filled")
local u34 = builderIcon("person-check", "Filled")
local premium = builderIcon("premium")

local function getSocialIcon(a1) -- Line: 20; upvalues: u26 (val), u13 (val)
    if not a1 then
        return nil
    end

    if a1.isBlocked then
        return u26
    end

    return u13[a1.friendStatus]
end

return function(a1, a2, a3, a4)
    -- Line: 30
    -- upvalues: u26 (val), u13 (val), u30 (val), u34 (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: FFlagHidePremiumIconography (val), premium (val)
    if not a1 then
        return nil
    end

    local v1 = if a4 then if not a4.isBlocked then u13[a4.friendStatus] else u26 else nil

    if v1 then
        return v1
    end

    if a3 and a3.isPlaceOwner then
        return u30
    end

    if a1.CustomPlayerIcons and a1.CustomPlayerIcons[a2.UserId] then
        return a1.CustomPlayerIcons[a2.UserId]
    end

    if a3 and a3.specialGroupIcon then
        return a3.specialGroupIcon
    end

    if a4 and a4.isFollowing then
        return u34
    end

    local v2 = a2.MembershipType == Enum.MembershipType.Premium

    if not FFlagEnableBlackbirdCheck then
        if v2 then
            return premium
        end

        return nil
    end

    local EngineFeature = game:GetEngineFeature("ReadHasRobloxSubscriptionLua")
        and a2.HasRobloxSubscription

    if EngineFeature then
        return a1.SubscriptionIcon
    end

    if not FFlagHidePremiumIconography and v2 then
        return premium
    end

    return nil
end