-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsNotifyChip
-- Decompile time: 6.98 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local Game = (require(Parent.DataHydration)).Game
local RoactUtils = require(Parent.RoactUtils)
local Localization = require(Parent.Localization)
local SduiChip = require(Parent.SduiFoundation).SduiChip
local ToastRodux = require(Parent.ToastRodux)
local ToastType = ToastRodux.Enums.ToastType
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local gameFollow = require(Parent.DiscoveryAnalytics).Events.gameFollow
local FFlagLuaAppAddUniverseIdToEngagementEvents = require(Parent.SharedFlags).FFlagLuaAppAddUniverseIdToEngagementEvents
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local useOptimisticUpdateStatus = require(ServerDrivenUi.Content.ExperienceDetails.Hooks.useOptimisticUpdateStatus)

return React.memo(function(a1)
    -- Line: 38
    -- upvalues: useDispatch (val), SignalsReact (val), Game (val), useLocalization (val), React (val), Players (val)
    -- upvalues: gameFollow (val), FFlagLuaAppAddUniverseIdToEngagementEvents (val), SetCurrentToastMessage (val)
    -- upvalues: ToastType (val), useOptimisticUpdateStatus (val), useAppPolicy (val), SduiChip (val), Foundation (val)
    -- types: a1: table
    local isFollowing, rootPlaceId
    local layoutOrder = a1.layoutOrder
    local universeId = a1.universeId
    local u4 = useDispatch()
    local v1 = SignalsReact.useSignalState(Game.getFollowingsStore(false).getAndFetchFollowing(universeId).data)

    if not v1 then
        isFollowing = false
    else
        isFollowing = v1.isFollowing

        if not isFollowing then
            isFollowing = false
        end
    end

    local v2 = SignalsReact.useSignalState(Game.getGameInfoStore(false).getAndFetchGameInfo(universeId).data)
    local name = v2 and v2.name or ""
    local u40 = useLocalization({
        notifications = "Feature.GameFollows.LabelNotifications",
        notificationsTurnedOn = {"Feature.GameFollows.TooltipTurnedOnNotifications", experienceName = name},
        notificationsTurnedOff = {"Feature.GameFollows.TooltipTurnedOffNotifications", experienceName = name},
    })

    if not v2 then
        rootPlaceId = nil
    else
        rootPlaceId = v2.rootPlaceId

        if not rootPlaceId then
            rootPlaceId = nil
        end
    end

    local v3 = {universeId, rootPlaceId, isFollowing}
    local v4 = {u4, name, u40}
    v3 = useOptimisticUpdateStatus(
        React.useCallback(
            function()
                -- Line: 59
                -- upvalues: isFollowing (val), rootPlaceId (val), Players (upval), gameFollow (upval)
                -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (upval), universeId (val), Game (upval)
                local v1 = not isFollowing

                if rootPlaceId then
                    gameFollow(
                        {
                            ctx = "ExperienceDetailsNotifyChip",
                            uid = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId),
                            placeId = rootPlaceId,
                            state = if not v1 then "off" else "on",
                            universeId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else universeId,
                        },
                        "ExperienceDetailsNotifyChip"
                    )
                end

                return Game.getFollowingsStore(false).updateFollowing(universeId, v1)
            end,
            v3
        ),
        (React.useCallback(
            function(a1) -- Line: 76; upvalues: u4 (val), SetCurrentToastMessage (upval), ToastType (upval), u40 (val)
                if not a1 then
                    return
                end

                if a1.type ~= "error" then
                    if a1.type == "success" then
                        if a1.isFollowing then
                            u4(
                                SetCurrentToastMessage({
                                    isLocalized = true,
                                    toastType = ToastType.NotificationsTurnedOn,
                                    toastMessage = u40.notificationsTurnedOn,
                                })
                            )
                            return
                        end

                        u4(
                            SetCurrentToastMessage({
                                isLocalized = true,
                                toastType = ToastType.NotificationsTurnedOff,
                                toastMessage = u40.notificationsTurnedOff,
                            })
                        )
                    end

                    return
                end

                local v1 = "Feature.GameFollows.TooltipFollowLimitReached"

                if a1.errorType == "LimitReached" then
                    v1 = "Feature.GameFollows.TooltipNotificationsLimitReached"
                elseif a1.errorType == "NetworkError" then
                    v1 = "Feature.Toast.NetworkingError.SomethingIsWrong"
                end

                local v2 = {}
                local GameFollowError = if a1.errorType ~= "LimitReached" then
                    ToastType.NetworkingError
                else
                    ToastType.GameFollowError
                v2.toastType = GameFollowError
                v2.toastMessage = v1

                u4(SetCurrentToastMessage(v2))
            end,
            v4
        ))
    )

    if not useAppPolicy(function(a1) -- Line: 114
        return a1.getNotificationsCanReceiveExperience()
    end) then
        return nil
    end

    return React.createElement(
        SduiChip,
        {
            text = u40.notifications,
            leadingIconName = Foundation.Enums.IconName.Bell,
            leadingIconVariant = if not isFollowing then nil else Foundation.Enums.IconVariant.Filled,
            onActivated = v3,
            layoutOrder = layoutOrder,
        }
    )
end)