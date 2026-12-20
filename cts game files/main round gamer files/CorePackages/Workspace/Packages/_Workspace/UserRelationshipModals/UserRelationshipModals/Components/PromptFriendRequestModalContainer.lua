-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals.Components.PromptFriendRequestModalContainer
-- Decompile time: 22.24 ms

local Players = game:GetService("Players")
local UserRelationshipModals = script:FindFirstAncestor("UserRelationshipModals")
local Parent = UserRelationshipModals.Parent
local React = require(Parent.React)
local useEffect = React.useEffect
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalUserId = (require(Parent.RobloxAppHooks)).useLocalUserId
local UserProfiles = require(Parent.UserProfiles)
local u40 = (require(Parent.DataHydration)).Friends.FriendsStore.get()
local Enums = require(Parent.DataHydration).Friends.Enums
local Analytics = require(UserRelationshipModals.Analytics)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local PromptFriendRequestModal = require(script.Parent.PromptFriendRequestModal)

function triggerToast(a1) -- Line: 28; upvalues: NotificationModalsManager (val); types: a1: string
    NotificationModalsManager.SetUIBloxToast({toastTitle = a1, sequenceNumber = DateTime.now().UnixTimestamp})
end

local u66 = UserProfiles.Stores.UserProfileStore.get()

return function(a1)
    -- Line: 43
    -- upvalues: useDispatch (val), useLocalUserId (val), Analytics (val), useEffect (val), useLocalization (val)
    -- upvalues: React (val), Signals (val), u66 (val), SignalsReact (val), Players (val), u40 (val), Enums (val)
    -- upvalues: PromptFriendRequestModal (val)
    -- types: a1: table
    local v1 = useDispatch()
    local v2 = useLocalUserId()
    local v3 = tonumber(v2) or 0
    local fireAnalyticsEvent = Analytics.useUserRelationshipModalAnalytics(Analytics.RelationshipTypes.Friends, v3, a1.userId).fireAnalyticsEvent
    local v4 = {fireAnalyticsEvent}

    useEffect(
        function() -- Line: 53; upvalues: fireAnalyticsEvent (val), Analytics (upval)
            fireAnalyticsEvent(Analytics.EventNames.ModalSeen)
        end,
        v4
    )

    local u24 = useLocalization({
        friendRequestSent = "Feature.Friends.Action.FriendRequestSent",
        somethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong",
    })
    local useMemo = React.useMemo
    local v5 = {a1.userId}
    v4 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 62; upvalues: Signals (upval), u66 (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 63; upvalues: u66 (upval), a1 (upval)
                    local v1 = u66.fetchNamesByUserIds({(tostring(a1.userId))})(a1_2)
                    local data = v1 and v1.data and v1.data[1]
                    local names = data and data.names

                    return {
                        combinedName = if not names then "" else names.getCombinedName(a1_2),
                        username = if not names then "" else names.getUsername(),
                    }
                end)
            end,
            v5
        ))
    )

    return React.createElement(
        PromptFriendRequestModal,
        {
            userId = a1.userId,
            displayName = v4.combinedName,
            username = v4.username,
            onClose = function() -- Line: 121; upvalues: fireAnalyticsEvent (val), Analytics (upval), a1 (val)
                fireAnalyticsEvent(Analytics.EventNames.ModalClosed)
                a1.onClose()
            end,
            onSendClicked = React.useCallback(
                function()
                    -- Line: 77
                    -- upvalues: fireAnalyticsEvent (val), Analytics (upval), Players (upval), a1 (val), u24 (val)
                    -- upvalues: u40 (upval), Enums (upval)
                    fireAnalyticsEvent(Analytics.EventNames.CreateActionPressed)

                    local PlayerByUserId = Players:GetPlayerByUserId(a1.userId)

                    if Players.LocalPlayer == nil or PlayerByUserId == nil then
                        ((u40.RequestFriendship(tostring(a1.userId), Enums.FriendshipOriginSourceType.InGame)):andThen(function()
                            -- Line: 97
                            -- upvalues: u24 (upval)
                            triggerToast(u24.friendRequestSent)
                        end)):catch(function(a1) -- Line: 100; upvalues: u24 (upval)
                            triggerToast(u24.somethingWentWrong)
                        end)
                    else
                        local success = pcall(function() -- Line: 87; upvalues: Players (upval), PlayerByUserId (val)
                            Players.LocalPlayer:RequestFriendship(PlayerByUserId)
                        end)
                        triggerToast(if not success then u24.somethingWentWrong else u24.friendRequestSent)
                    end

                    a1.onClose()
                end,
                {
                    v2,
                    a1.userId,
                    v1,
                    a1.onClose,
                    u24.friendRequestSent,
                    u24.somethingWentWrong,
                    fireAnalyticsEvent,
                }
            ),
            inputDelay = a1.inputDelay,
        }
    )
end