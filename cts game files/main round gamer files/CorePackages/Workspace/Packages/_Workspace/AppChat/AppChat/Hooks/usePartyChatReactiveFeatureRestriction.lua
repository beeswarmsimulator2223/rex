-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.usePartyChatReactiveFeatureRestriction
-- Decompile time: 6.61 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AbuseVector = require(Parent.UniversalFeatureRestrictions.AbuseVector)
local AppChatNetworking = require(Parent.AppChatNetworking)
local partyChatTimeoutReceivedSignal = require(Parent.InterventionShared).Signals.partyChatTimeoutReceivedSignal
local React = require(Parent.React)
local showFeatureRestriction = require(Parent.UniversalFeatureRestrictions.showFeatureRestriction)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local ChatModerationStatusRefreshCoordinator = require(AppChat.Stores.ChatModerationStatusRefreshCoordinator)
local getResponseBody = require(AppChat.Stores.Ingestion.getResponseBody)
local serializeChatTimeoutRange = require(AppChat.Utils.serializeChatTimeoutRange)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions
local u55 = (require(AppChat.Logger)):new(script.Name)

return function(a1)
    -- Line: 23
    -- upvalues: useDispatch (val), React (val), FFlagAppChatReactiveFeatureRestrictions (val)
    -- upvalues: ChatModerationStatusRefreshCoordinator (val), AppChatNetworking (val), getResponseBody (val)
    -- upvalues: serializeChatTimeoutRange (val), showFeatureRestriction (val), AbuseVector (val)
    -- upvalues: partyChatTimeoutReceivedSignal (val), u55 (val)
    -- types: a1: boolean
    local u2 = useDispatch()
    local v1 = {u2, a1}

    React.useEffect(
        function()
            -- Line: 26
            -- upvalues: FFlagAppChatReactiveFeatureRestrictions (upval), a1 (val)
            -- upvalues: ChatModerationStatusRefreshCoordinator (upval), u2 (val), AppChatNetworking (upval)
            -- upvalues: getResponseBody (upval), serializeChatTimeoutRange (upval), showFeatureRestriction (upval)
            -- upvalues: AbuseVector (upval), partyChatTimeoutReceivedSignal (upval), u55 (upval)
            if FFlagAppChatReactiveFeatureRestrictions and a1 then
                local u2_2 = false
                local u5 = ChatModerationStatusRefreshCoordinator.createOwner()
                local u10 = ChatModerationStatusRefreshCoordinator.enqueue(
                    u5,
                    function() -- Line: 34; upvalues: u2 (upval), AppChatNetworking (upval)
                        return u2(AppChatNetworking.rodux.GetChatModerationStatuses.API())
                    end
                )

                ;(u10.promise:andThen(function(a1)
                    -- Line: 39
                    -- upvalues: getResponseBody (upval), serializeChatTimeoutRange (upval), u2_2 (ref)
                    -- upvalues: ChatModerationStatusRefreshCoordinator (upval), u10 (val)
                    -- upvalues: showFeatureRestriction (upval), AbuseVector (upval)
                    -- upvalues: partyChatTimeoutReceivedSignal (upval)
                    local v1 = getResponseBody(a1)
                    local user_timeout_range = if not v1 then nil else v1.user_timeout_range
                    local v2 = if not user_timeout_range then
                        nil
                    else
                        serializeChatTimeoutRange(user_timeout_range)

                    if not u2_2
                        and ChatModerationStatusRefreshCoordinator.isLatestGeneration(u10.generation)
                        and v2 ~= nil
                        and v2.requiresAcknowledgement == true then
                        showFeatureRestriction(
                            AbuseVector.PartyChat,
                            {
                                onAcknowledgementSuccess = function() -- Line: 51; upvalues: partyChatTimeoutReceivedSignal (upval)
                                    partyChatTimeoutReceivedSignal:fire(nil)
                                end,
                            }
                        )
                    end
                end)):catch(function() -- Line: 57; upvalues: u55 (upval)
                    u55:warning("Failed to refresh Party Chat moderation status on entry")
                end)

                return function()
                    -- Line: 61
                    -- upvalues: u2_2 (ref), ChatModerationStatusRefreshCoordinator (upval), u5 (val)
                    u2_2 = true
                    ChatModerationStatusRefreshCoordinator.cancelOwner(u5)
                end
            end

            return nil
        end,
        v1
    )
end