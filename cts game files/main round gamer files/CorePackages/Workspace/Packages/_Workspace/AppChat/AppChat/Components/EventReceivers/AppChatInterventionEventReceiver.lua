-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.AppChatInterventionEventReceiver
-- Decompile time: 4.73 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local AppChatNetworking = require(Parent.AppChatNetworking)
local ChatModerationStatusRefreshCoordinator = require(AppChat.Stores.ChatModerationStatusRefreshCoordinator)
local getContainsChatSetting = require(AppChat.Utils.getContainsChatSetting)
local partyChatTimeoutReceivedSignal = require(Parent.InterventionShared).Signals.partyChatTimeoutReceivedSignal
local u41 = (require(AppChat.Logger)):new(script.Name)
local FFlagAppChatReactiveFeatureRestrictions = (require(Parent.SharedFlags)).FFlagAppChatReactiveFeatureRestrictions

return function(a1)
    -- Line: 18
    -- upvalues: useDispatch (val), FFlagAppChatReactiveFeatureRestrictions (val), React (val)
    -- upvalues: ChatModerationStatusRefreshCoordinator (val), RealtimeDelivery (val), getContainsChatSetting (val)
    -- upvalues: AppChatNetworking (val), u41 (val), partyChatTimeoutReceivedSignal (val)
    -- types: a1: table
    local u10
    local u2 = useDispatch()

    if not FFlagAppChatReactiveFeatureRestrictions then
        u10 = nil
    else
        local v1 = {u2}
        u10 = React.useMemo(
            function() -- Line: 22; upvalues: ChatModerationStatusRefreshCoordinator (upval)
                return ChatModerationStatusRefreshCoordinator.createOwner()
            end,
            v1
        )
    end

    local v2 = {if not FFlagAppChatReactiveFeatureRestrictions then u2 else u10, u2}
    RealtimeDelivery.useRealtimeNamespace(
        "UserSettingsChanged",
        function(a1)
            -- Line: 29
            -- upvalues: getContainsChatSetting (upval), FFlagAppChatReactiveFeatureRestrictions (upval)
            -- upvalues: ChatModerationStatusRefreshCoordinator (upval), u10 (val), u2 (val), AppChatNetworking (upval)
            -- upvalues: u41 (upval)
            if a1.SettingsChanged and getContainsChatSetting(a1.SettingsChanged) then
                if FFlagAppChatReactiveFeatureRestrictions then
                    (ChatModerationStatusRefreshCoordinator.enqueue(
                        u10,
                        function() -- Line: 33; upvalues: u2 (upval), AppChatNetworking (upval)
                            return u2(AppChatNetworking.rodux.GetChatModerationStatuses.API())
                        end
                    )).promise:catch(function(a1) -- Line: 36; upvalues: u41 (upval)
                        u41:warning("NetworkingChat failure in UserSettingsChanged->GetChatModerationStatuses, Status: " .. (tostring(a1)))
                    end)
                    return
                end

                ;(u2((AppChatNetworking.rodux.GetChatModerationStatuses.API()))):catch(function(a1)
                    -- Line: 43
                    -- upvalues: u41 (upval)
                    u41:warning("NetworkingChat failure in UserSettingsChanged->GetChatModerationStatuses, Status: " .. (tostring(a1)))
                end)
            end
        end,
        v2
    )

    local v3 = {if not FFlagAppChatReactiveFeatureRestrictions then u2 else u10, u2}
    React.useEffect(
        function()
            -- Line: 60
            -- upvalues: partyChatTimeoutReceivedSignal (upval), FFlagAppChatReactiveFeatureRestrictions (upval)
            -- upvalues: ChatModerationStatusRefreshCoordinator (upval), u10 (val), u2 (val), AppChatNetworking (upval)
            -- upvalues: u41 (upval)
            local u4 = partyChatTimeoutReceivedSignal:connect(function(a1)
                -- Line: 61
                -- upvalues: FFlagAppChatReactiveFeatureRestrictions (upval)
                -- upvalues: ChatModerationStatusRefreshCoordinator (upval), u10 (upval), u2 (upval)
                -- upvalues: AppChatNetworking (upval), u41 (upval)
                if FFlagAppChatReactiveFeatureRestrictions then
                    local v1 = u10
                    ;(ChatModerationStatusRefreshCoordinator.enqueue(
                        v1,
                        function() -- Line: 63; upvalues: u2 (upval), AppChatNetworking (upval), a1 (val)
                            return u2(
                                AppChatNetworking.rodux.GetChatModerationStatuses.API(
                                    if not a1 then {} else {a1}
                                )
                            )
                        end
                    )).promise:catch(function(a1) -- Line: 70; upvalues: u41 (upval)
                        u41:warning("NetworkingChat failure in partyChatTimeoutReceivedSignal->GetChatModerationStatuses, Status: " .. (tostring(a1)))
                    end)

                    return
                end

                local v2 = if not a1 then {} else {a1}
                ;(u2((AppChatNetworking.rodux.GetChatModerationStatuses.API(v2)))):catch(function(a1)
                    -- Line: 81
                    -- upvalues: u41 (upval)
                    u41:warning("NetworkingChat failure in partyChatTimeoutReceivedSignal->GetChatModerationStatuses, Status: " .. (tostring(a1)))
                end)
            end)
            return function()
                -- Line: 90
                -- upvalues: u4 (val), FFlagAppChatReactiveFeatureRestrictions (upval)
                -- upvalues: ChatModerationStatusRefreshCoordinator (upval), u10 (upval)
                if u4 then
                    u4:disconnect()
                end

                if FFlagAppChatReactiveFeatureRestrictions then
                    ChatModerationStatusRefreshCoordinator.cancelOwner(u10)
                end
            end
        end,
        v3
    )

    return nil
end