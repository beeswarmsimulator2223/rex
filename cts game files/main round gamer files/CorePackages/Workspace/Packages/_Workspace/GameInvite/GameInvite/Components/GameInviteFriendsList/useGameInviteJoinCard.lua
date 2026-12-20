-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.useGameInviteJoinCard
-- Decompile time: 3.23 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local DataHydration = require(Parent.DataHydration)
local GameInviteLeaveServerConfirmation = require(script.Parent.GameInviteLeaveServerConfirmation)
local joinFriendFromExperience = require(script.Parent.joinFriendFromExperience)
local isInOtherServerOfThisExperience = require(GameInvite.utils.isInOtherServerOfThisExperience)
local isJoinVisible = require(GameInvite.utils.isJoinVisible)
local FFlagGameInviteHidePresenceInOtherExperience = require(GameInvite.Flags.FFlagGameInviteHidePresenceInOtherExperience)
local NotificationsCommon = require(Parent.NotificationsCommon)
local u37 = {skipFetch = true}

local function getInExperienceGameJoinCard() -- Line: 31; upvalues: Parent (val)
    return require(Parent.GameJoinCard).getInExperienceGameJoinCard()
end

return function(a1, a2)
    -- Line: 35
    -- upvalues: React (val), DataHydration (val), u37 (val), FFlagGameInviteHidePresenceInOtherExperience (val)
    -- upvalues: NotificationsCommon (val), isJoinVisible (val), isInOtherServerOfThisExperience (val)
    -- upvalues: GameInviteLeaveServerConfirmation (val), Parent (val), joinFriendFromExperience (val)
    -- types: a1: string, a2: string
    local v1, u6 = React.useState(nil)
    local v2 = {a1, a2}
    local v3 = React.useCallback(
        function(a1_2)
            -- Line: 38
            -- upvalues: DataHydration (upval), u37 (upval), FFlagGameInviteHidePresenceInOtherExperience (upval)
            -- upvalues: NotificationsCommon (upval), isJoinVisible (upval), a2 (val), u6 (val)
            -- upvalues: isInOtherServerOfThisExperience (upval), a1 (val)
            -- types: a1_2: string
            local v1 = DataHydration.Presence.PresenceStore.get().GetPresenceByUserId(a1_2, u37).data(false)

            if FFlagGameInviteHidePresenceInOtherExperience
                and NotificationsCommon.isGameInviteJoinForPioneerEnabled
                and not isJoinVisible(v1, a2) then
                return
            end

            u6({userId = a1_2, isLeavingServer = isInOtherServerOfThisExperience(v1, a1, a2)})
        end,
        v2
    )
    local v4 = React.useCallback(
        function() -- Line: 55; upvalues: u6 (val)
            u6(nil)
        end,
        {}
    )
    v2 = if v1 ~= nil then
        if not v1.isLeavingServer then
            require(Parent.GameJoinCard).getInExperienceGameJoinCard()
        else
            GameInviteLeaveServerConfirmation
    else
        nil

    return {
        userId = if not v1 then nil else v1.userId,
        open = v3,
        close = v4,
        join = joinFriendFromExperience,
        cardComponent = v2,
    }
end