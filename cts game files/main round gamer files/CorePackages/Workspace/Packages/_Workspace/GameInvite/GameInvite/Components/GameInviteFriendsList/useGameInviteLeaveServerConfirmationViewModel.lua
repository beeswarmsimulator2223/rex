-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.useGameInviteLeaveServerConfirmationViewModel
-- Decompile time: 4.58 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local DataHydration = require(Parent.DataHydration)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local FFlagGameInviteHidePresenceInOtherExperience = require(GameInvite.Flags.FFlagGameInviteHidePresenceInOtherExperience)
local NotificationsCommon = require(Parent.NotificationsCommon)
local isInCurrentExperience = require(GameInvite.utils.isInCurrentExperience)
local isInThisServer = require(GameInvite.utils.isInThisServer)

require(script.Parent.joinFriendFromExperience)

local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local InGame = DataHydration.Presence.PresenceEnums.PresenceType.InGame
local u52 = {skipFetch = true}

local function getJoinTarget(a1, a2)
    -- Line: 45
    -- upvalues: NotificationsCommon (val), FFlagGameInviteHidePresenceInOtherExperience (val)
    -- upvalues: isInCurrentExperience (val), InGame (val), isInThisServer (val)
    -- types: a1: string
    local isGameInviteJoinForPioneerEnabled = NotificationsCommon.isGameInviteJoinForPioneerEnabled

    if FFlagGameInviteHidePresenceInOtherExperience and isGameInviteJoinForPioneerEnabled then
        if a2 ~= nil and a2.gameId ~= "" and isInCurrentExperience(a2) then
            if a2 ~= nil
                and a2.userPresenceType == InGame
                and a2.universeId ~= ""
                and not isInThisServer(a2, game.JobId) then
                return {
                    userId = a1,
                    placeId = a2.placeId,
                    rootPlaceId = a2.rootPlaceId,
                    universeId = a2.universeId,
                }
            end

            return nil
        end

        return nil
    end

    if a2 ~= nil
        and a2.userPresenceType == InGame
        and a2.universeId ~= ""
        and not isInThisServer(a2, game.JobId) then
        return {
            userId = a1,
            placeId = a2.placeId,
            rootPlaceId = a2.rootPlaceId,
            universeId = a2.universeId,
        }
    end

    return nil
end

return function(a1)
    -- Line: 71
    -- upvalues: useGetPresenceByUserId (val), u52 (val), React (val), getJoinTarget (val), NavigateBack (val)
    -- upvalues: InputHandlers (val)
    -- types: a1: table
    local userId = a1.userId
    local onJoin = a1.onJoin
    local onClose = a1.onClose
    local u7 = useGetPresenceByUserId(userId, u52)
    local v1 = {userId, u7}
    local u14 = React.useMemo(
        function() -- Line: 77; upvalues: getJoinTarget (upval), userId (val), u7 (val)
            return (getJoinTarget(userId, u7))
        end,
        v1
    )
    local u18 = React.useRef(false)
    local v2 = {u14, onJoin, onClose}
    local u26 = React.useCallback(
        function(a1) -- Line: 82; upvalues: u14 (val), u18 (val), onJoin (val), onClose (val); types: a1: boolean
            if a1 and u14 ~= nil then
                if u18.current then
                    return nil
                end

                u18.current = true
                onJoin(u14)
            end

            onClose()

            return nil
        end,
        v2
    )
    local v3 = {u26}

    return {
        titleKey = "Notifications.ToastNotifications.Title.LeavingServer",
        bodyKey = "Notifications.ToastNotifications.Label.LeaveServerConfirmation",
        closeCallback = u26,
        focusEventHandlers = React.useMemo(
            function() -- Line: 94; upvalues: NavigateBack (upval), InputHandlers (upval), u26 (val)
                local v1 = {}
                local v2 = NavigateBack
                v1[v2] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 97; upvalues: u26 (upval)
                        u26(false)
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v3
        ),
    }
end