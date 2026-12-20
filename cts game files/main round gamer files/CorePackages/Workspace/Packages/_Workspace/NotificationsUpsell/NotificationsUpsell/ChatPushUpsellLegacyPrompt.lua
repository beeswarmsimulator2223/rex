-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.ChatPushUpsellLegacyPrompt
-- Decompile time: 7.22 ms

local Parent = script.Parent.Parent
local default = require(Parent.LoggingProtocol).default
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
local ModalEventConstants = require(script.Parent.Analytics.ModalEventConstants)
local PushUpsellEventName = require(script.Parent.Analytics.RobloxTelemetryConfigs.PushUpsellEventName)
local NotificationsUpsellConstants = require(script.Parent.NotificationsUpsellConstants)
local setupPushNotificationsUpsell = require(script.Parent.setupPushNotificationsUpsell)
local u43 = {}
u43[ModalEventConstants.EntryPoint] = ModalEventConstants.EntryPointChat
u43[ModalEventConstants.Variant] = ModalEventConstants.VariantLegacy
local u50, u51 = createSessionScopedSignal(false)
local u54, u55 = createSessionScopedSignal(false)

local function openLegacyUpsell()
    -- Line: 31
    -- upvalues: NotificationsUpsellConstants (val), setupPushNotificationsUpsell (val), default (val)
    -- upvalues: PushUpsellEventName (val), ModalEventConstants (val), u43 (val)
    local PushUpsellChat = NotificationsUpsellConstants.ModalKey.PushUpsellChat
    ;(setupPushNotificationsUpsell.ShouldShowUpsell(PushUpsellChat)):andThen(function(a1)
        -- Line: 33
        -- upvalues: default (upval), PushUpsellEventName (upval), ModalEventConstants (upval)
        -- upvalues: setupPushNotificationsUpsell (upval), PushUpsellChat (val), u43 (upval)
        if not a1 then
            return
        end

        local v1 = default
        local v2 = PushUpsellEventName
        local v3 = {}
        v3[ModalEventConstants.ActionType] = ModalEventConstants.ShouldRequest
        v3[ModalEventConstants.EntryPoint] = ModalEventConstants.EntryPointChat
        v3[ModalEventConstants.Variant] = ModalEventConstants.VariantLegacy

        v1:logRobloxTelemetryEvent(
            v2,
            {},
            v3,
            ModalEventConstants.ModalContextPushEduUpsell
        )

        setupPushNotificationsUpsell.OpenModal(PushUpsellChat, true, ModalEventConstants.EntryPointChat, u43)
    end)
end

return {
    handlePromptsResponse = function(a1) -- Line: 46; upvalues: u50 (val), SharedFlags (val), u51 (val), u55 (val)
        if not u50(false) and type(a1) == "table" then
            local custom_prompts = a1.custom_prompts

            if type(custom_prompts) == "table"
                and custom_prompts[SharedFlags.FStringChatPushUpsellLegacyCustomPromptName] ~= nil then
                u51(true)
                u55(true)
            end
        end
    end,
    useOpenPendingLegacyUpsell = function()
        -- Line: 65
        -- upvalues: React (val), Signals (val), u54 (val), u55 (val), NotificationsUpsellConstants (val)
        -- upvalues: setupPushNotificationsUpsell (val), default (val), PushUpsellEventName (val)
        -- upvalues: ModalEventConstants (val), u43 (val)
        React.useEffect(
            function()
                -- Line: 66
                -- upvalues: Signals (upval), u54 (upval), u55 (upval), NotificationsUpsellConstants (upval)
                -- upvalues: setupPushNotificationsUpsell (upval), default (upval), PushUpsellEventName (upval)
                -- upvalues: ModalEventConstants (upval), u43 (upval)
                return Signals.createEffect(function(a1)
                    -- Line: 67
                    -- upvalues: u54 (upval), u55 (upval), NotificationsUpsellConstants (upval)
                    -- upvalues: setupPushNotificationsUpsell (upval), default (upval), PushUpsellEventName (upval)
                    -- upvalues: ModalEventConstants (upval), u43 (upval)
                    if u54(a1) then
                        u55(false)

                        local PushUpsellChat = NotificationsUpsellConstants.ModalKey.PushUpsellChat
                        ;(setupPushNotificationsUpsell.ShouldShowUpsell(PushUpsellChat)):andThen(function(a1)
                            -- Line: 33
                            -- upvalues: default (upval), PushUpsellEventName (upval), ModalEventConstants (upval)
                            -- upvalues: setupPushNotificationsUpsell (upval), PushUpsellChat (val), u43 (upval)
                            if not a1 then
                                return
                            end

                            local v1 = default
                            local v2 = PushUpsellEventName
                            local v3 = {}
                            v3[ModalEventConstants.ActionType] = ModalEventConstants.ShouldRequest
                            v3[ModalEventConstants.EntryPoint] = ModalEventConstants.EntryPointChat
                            v3[ModalEventConstants.Variant] = ModalEventConstants.VariantLegacy

                            v1:logRobloxTelemetryEvent(
                                v2,
                                {},
                                v3,
                                ModalEventConstants.ModalContextPushEduUpsell
                            )

                            setupPushNotificationsUpsell.OpenModal(PushUpsellChat, true, ModalEventConstants.EntryPointChat, u43)
                        end)
                    end
                end)
            end,
            {}
        )
    end,
}