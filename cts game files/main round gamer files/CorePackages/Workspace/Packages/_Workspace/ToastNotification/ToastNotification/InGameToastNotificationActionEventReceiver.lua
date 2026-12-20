-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.InGameToastNotificationActionEventReceiver
-- Decompile time: 10.71 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local MessageBusService = game:GetService("MessageBusService")
local React = require(Parent.React)
local LifecycleEvents = require(script.Parent.utils.LifecycleEvents)
local NotificationTypeEnum = (require(Parent_2.type)).NotificationTypeEnum
local GuiObjectUtils = require(Parent.GuiObjectUtils)
local Logger = require(Parent_2.Logger)
local FFlagEnablePresenceOnlineInviteReceiver = require(Parent_2.Flags.FFlagEnablePresenceOnlineInviteReceiver)
local FFlagToastFriendRequestActionWithoutPlayer = require(Parent_2.Flags.FFlagToastFriendRequestActionWithoutPlayer)
local respondToFriendRequest = require(Parent_2.Requests.respondToFriendRequest)
local logFriendRequestToastAction = require(Parent_2.analytics.logFriendRequestToastAction)
local useProperty = GuiObjectUtils.useProperty
local MessageId = MessageBusService:GetMessageId("ToastNotifications", "PresenceOnlineToast")

return function()
    -- Line: 27
    -- upvalues: useProperty (val), Players (val), FFlagEnablePresenceOnlineInviteReceiver (val), React (val)
    -- upvalues: LifecycleEvents (val), NotificationTypeEnum (val), HttpService (val)
    -- upvalues: FFlagToastFriendRequestActionWithoutPlayer (val), respondToFriendRequest (val)
    -- upvalues: logFriendRequestToastAction (val), Logger (val), Parent (val), MessageBusService (val), MessageId (val)
    local u3 = useProperty(Players, "LocalPlayer")
    local u9 = if not FFlagEnablePresenceOnlineInviteReceiver then nil else useProperty(game, "PlaceId")
    local v1 = {u3}

    React.useEffect(
        function()
            -- Line: 31
            -- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), HttpService (upval), u3 (val)
            -- upvalues: Players (upval), FFlagToastFriendRequestActionWithoutPlayer (upval)
            -- upvalues: respondToFriendRequest (upval), logFriendRequestToastAction (upval), Logger (upval)
            local u9 = LifecycleEvents:RegisterCallback(
                LifecycleEvents.ToastEvents.UserAction,
                NotificationTypeEnum.FriendRequestReceived,
                function(a1)
                    -- Line: 35
                    -- upvalues: HttpService (upval), u3 (upval), Players (upval)
                    -- upvalues: FFlagToastFriendRequestActionWithoutPlayer (upval), respondToFriendRequest (upval)
                    -- upvalues: logFriendRequestToastAction (upval), Logger (upval)
                    if a1
                        and a1.userActionType == "click"
                        and a1.notificationData
                        and a1.visualItem then
                        local senderUserId = HttpService:JSONDecode(a1.visualItem.actionEventParams).senderUserId

                        if senderUserId and u3 then
                            local PlayerByUserId = Players:GetPlayerByUserId((tonumber(senderUserId)))
                            local eventName = a1.visualItem.eventName

                            if FFlagToastFriendRequestActionWithoutPlayer and not PlayerByUserId then
                                if eventName ~= "AcceptFriend" and eventName ~= "IgnoreFriend" then
                                    if a1.visualItem.eventName == "AcceptFriend" then
                                        u3:RequestFriendship(PlayerByUserId)
                                        return
                                    end

                                    if a1.visualItem.eventName == "IgnoreFriend" then
                                        u3:RevokeFriendship(PlayerByUserId)
                                    end

                                    return
                                end

                                local u24 = if eventName ~= "AcceptFriend" then "decline" else "accept"
                                ;((respondToFriendRequest(senderUserId, u24 == "accept")):andThen(function()
                                    -- Line: 56
                                    -- upvalues: logFriendRequestToastAction (upval), u24 (val)
                                    logFriendRequestToastAction(u24, "success")
                                end)):catch(function(a1)
                                    -- Line: 59
                                    -- upvalues: Logger (upval), u24 (val), logFriendRequestToastAction (upval)
                                    Logger:warning((("Friend request toast %* failed: %*"):format(u24, (tostring(a1)))))
                                    logFriendRequestToastAction(u24, "failure")
                                end)

                                return
                            end

                            if a1.visualItem.eventName == "AcceptFriend" then
                                u3:RequestFriendship(PlayerByUserId)
                                return
                            end

                            if a1.visualItem.eventName == "IgnoreFriend" then
                                u3:RevokeFriendship(PlayerByUserId)
                            end
                        end
                    end
                end
            )
            return function() -- Line: 72; upvalues: u9 (val)
                u9()
            end
        end,
        v1
    )

    if FFlagEnablePresenceOnlineInviteReceiver then
        local v2 = require(Parent.NotificationsCommon).LocalizationHelper.getLocalizedStrings({
            inviteSuccess = "Feature.SocialContextToast.Message.InvitationConfirmation",
            inviteFailure = "Feature.SocialContextToast.Message.InvitationFailure",
        })
        local inviteSuccess = v2.inviteSuccess
        local inviteFailure = v2.inviteFailure
        local v3 = {u3, u9, inviteSuccess, inviteFailure}

        React.useEffect(
            function()
                -- Line: 86
                -- upvalues: MessageBusService (upval), MessageId (upval), u3 (val), u9 (val), Parent (upval)
                -- upvalues: Logger (upval), inviteSuccess (val), inviteFailure (val)
                local u0 = true
                local u8 = MessageBusService:Subscribe(
                    MessageId,
                    function(a1)
                        -- Line: 88
                        -- upvalues: u3 (upval), u9 (upval), Parent (upval), Logger (upval), u0 (ref)
                        -- upvalues: inviteSuccess (upval), inviteFailure (upval)
                        if type(a1) ~= "table" then
                            return
                        end

                        local senderUserId = a1.senderUserId

                        if senderUserId and u3 and u9 and not (u9 <= 0) then
                            local PostSendExperienceInvite = (require(Parent.GameInvite)).PostSendExperienceInvite
                            local GuiService = require(Parent.MockableProxyServices).GuiService
                            local HttpRequest = require(Parent.HttpRequest)

                            ;(PostSendExperienceInvite(
                                HttpRequest.config({
                                    maxRetryCount = 0,
                                    requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
                                }),
                                tostring(senderUserId),
                                tostring(u9),
                                "OnlineFriendPresence"
                            )):andThen(
                                function()
                                    -- Line: 112
                                    -- upvalues: Logger (upval), u0 (upval), GuiService (val), inviteSuccess (upval)
                                    Logger:info("PresenceOnlineToast experience invite sent")

                                    if u0 then
                                        GuiService:SendNotification({Title = inviteSuccess})
                                    end
                                end,
                                function()
                                    -- Line: 119
                                    -- upvalues: Logger (upval), u0 (upval), GuiService (val), inviteFailure (upval)
                                    Logger:warning("PresenceOnlineToast experience invite failed")

                                    if u0 then
                                        GuiService:SendNotification({Title = inviteFailure})
                                    end
                                end
                            )
                        end
                    end,
                    false,
                    false
                )

                return function() -- Line: 129; upvalues: u0 (ref), u8 (val)
                    u0 = false
                    u8:Disconnect()
                end
            end,
            v3
        )
    end
end