-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.CheckAndOpenChatPushUpsell
-- Decompile time: 12.79 ms

local IXPService = game:GetService("IXPService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local RoactNavigation = require(Parent.RoactNavigation)
local useUserExperiment = require(Parent.RoactAppExperiment).useUserExperiment
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local AppPage = require(Parent.RobloxAppEnums).AppPage
local default = require(Parent.LoggingProtocol).default
local NotificationsUpsell = require(Parent.NotificationsUpsell)
local useChatIsVisible = require(AppChat.Hooks.useChatIsVisible)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local PushUpsellEventConfig = NotificationsUpsell.PushUpsellEventConfig
local ModalEventConstants = NotificationsUpsell.ModalEventConstants
local setupPushNotificationsUpsell = NotificationsUpsell.setupPushNotificationsUpsell
local NotificationsUpsellConstants = NotificationsUpsell.NotificationsUpsellConstants
local GetFStringPushUpsellChatVariantName = (require(Parent.SharedFlags)).GetFStringPushUpsellChatVariantName

return function()
    -- Line: 27
    -- upvalues: useNavigationFocus (val), useNavigation (val), useChatIsVisible (val), useIsInExperience (val)
    -- upvalues: React (val), useUserExperiment (val), AppUserLayers (val), GetFStringPushUpsellChatVariantName (val)
    -- upvalues: RoactNavigation (val), setupPushNotificationsUpsell (val), NotificationsUpsellConstants (val)
    -- upvalues: IXPService (val), default (val), PushUpsellEventConfig (val), ModalEventConstants (val), AppPage (val)
    local u1 = useNavigationFocus()
    local u3 = useNavigation()
    local u5 = useChatIsVisible()
    local u7 = useIsInExperience()
    local u11, u12 = React.useState(false)
    local u18 = useUserExperiment(
        {AppUserLayers.SocialAppChat},
        function(a1) -- Line: 36; upvalues: AppUserLayers (upval), GetFStringPushUpsellChatVariantName (upval)
            local v1 = a1[AppUserLayers.SocialAppChat] or {}
            return {pushUpsellChatVariant = v1[GetFStringPushUpsellChatVariantName()] or -1}
        end
    )

    React.useEffect(
        function() -- Line: 45; upvalues: u3 (val), RoactNavigation (upval), u12 (val)
            local u6 = u3.addListener(
                RoactNavigation.Events.WillBlur,
                function(a1) -- Line: 46; upvalues: u12 (upval)
                    if a1.action.routeName == "ChatConversation" then
                        u12(true)
                    end
                end
            )
            return function() -- Line: 53; upvalues: u6 (val)
                u6.remove()
            end
        end,
        {}
    )

    local function showUpsellOnChatLanding()
        -- Line: 58
        -- upvalues: setupPushNotificationsUpsell (upval), NotificationsUpsellConstants (upval), IXPService (upval)
        -- upvalues: AppUserLayers (upval), default (upval), PushUpsellEventConfig (upval), ModalEventConstants (upval)
        -- upvalues: AppPage (upval)
        (setupPushNotificationsUpsell.ShouldShowUpsell(NotificationsUpsellConstants.ModalKey.PushUpsellChat)):andThen(function(a1)
            -- Line: 59
            -- upvalues: IXPService (upval), AppUserLayers (upval), default (upval), PushUpsellEventConfig (upval)
            -- upvalues: ModalEventConstants (upval), AppPage (upval), setupPushNotificationsUpsell (upval)
            -- upvalues: NotificationsUpsellConstants (upval)
            if not a1 then
                return
            end

            IXPService:LogUserLayerExposure(AppUserLayers.SocialAppChat)

            local v1 = default
            local v2 = PushUpsellEventConfig
            local v3 = {}
            v3[ModalEventConstants.ActionType] = ModalEventConstants.ShouldRequest
            v3[ModalEventConstants.EntryPoint] = AppPage.Chat

            v1:logRobloxTelemetryEvent(
                v2,
                {},
                v3,
                ModalEventConstants.ModalContextPushEduUpsell
            )

            setupPushNotificationsUpsell.OpenModal(NotificationsUpsellConstants.ModalKey.PushUpsellChat, true, AppPage.Chat)
        end)
    end

    local function showUpsellWhenReturnFromConversation()
        -- Line: 73
        -- upvalues: u11 (val), u12 (val), setupPushNotificationsUpsell (upval), NotificationsUpsellConstants (upval)
        -- upvalues: IXPService (upval), AppUserLayers (upval), default (upval), PushUpsellEventConfig (upval)
        -- upvalues: ModalEventConstants (upval)
        if not u11 then
            return
        end

        u12(false)

        ;(setupPushNotificationsUpsell.ShouldShowUpsell(NotificationsUpsellConstants.ModalKey.PushUpsellChat)):andThen(function(a1)
            -- Line: 79
            -- upvalues: IXPService (upval), AppUserLayers (upval), default (upval), PushUpsellEventConfig (upval)
            -- upvalues: ModalEventConstants (upval), setupPushNotificationsUpsell (upval)
            -- upvalues: NotificationsUpsellConstants (upval)
            if not a1 then
                return
            end

            IXPService:LogUserLayerExposure(AppUserLayers.SocialAppChat)

            local v1 = default
            local v2 = PushUpsellEventConfig
            local v3 = {}
            v3[ModalEventConstants.ActionType] = ModalEventConstants.ShouldRequest
            v3[ModalEventConstants.EntryPoint] = "ChatConversation"

            v1:logRobloxTelemetryEvent(
                v2,
                {},
                v3,
                ModalEventConstants.ModalContextPushEduUpsell
            )

            setupPushNotificationsUpsell.OpenModal(NotificationsUpsellConstants.ModalKey.PushUpsellChat, true, "ChatConversation")
        end)
    end

    local v1 = {u5, u1}

    React.useEffect(
        function()
            -- Line: 93
            -- upvalues: u5 (val), u1 (val), u7 (val), u18 (val), setupPushNotificationsUpsell (upval)
            -- upvalues: NotificationsUpsellConstants (upval), IXPService (upval), AppUserLayers (upval)
            -- upvalues: default (upval), PushUpsellEventConfig (upval), ModalEventConstants (upval), AppPage (upval)
            -- upvalues: u11 (val), u12 (val)
            if u5
                and u1
                and not u7
                and u18.pushUpsellChatVariant ~= nil
                and not (u18.pushUpsellChatVariant < 0) then
                if u18.pushUpsellChatVariant == 1 then
                    (setupPushNotificationsUpsell.ShouldShowUpsell(NotificationsUpsellConstants.ModalKey.PushUpsellChat)):andThen(function(a1)
                        -- Line: 59
                        -- upvalues: IXPService (upval), AppUserLayers (upval), default (upval)
                        -- upvalues: PushUpsellEventConfig (upval), ModalEventConstants (upval), AppPage (upval)
                        -- upvalues: setupPushNotificationsUpsell (upval), NotificationsUpsellConstants (upval)
                        if not a1 then
                            return
                        end

                        IXPService:LogUserLayerExposure(AppUserLayers.SocialAppChat)

                        local v1 = default
                        local v2 = PushUpsellEventConfig
                        local v3 = {}
                        v3[ModalEventConstants.ActionType] = ModalEventConstants.ShouldRequest
                        v3[ModalEventConstants.EntryPoint] = AppPage.Chat

                        v1:logRobloxTelemetryEvent(
                            v2,
                            {},
                            v3,
                            ModalEventConstants.ModalContextPushEduUpsell
                        )

                        setupPushNotificationsUpsell.OpenModal(NotificationsUpsellConstants.ModalKey.PushUpsellChat, true, AppPage.Chat)
                    end)
                    return
                end

                if u18.pushUpsellChatVariant == 2 then
                    if not u11 then
                        return
                    end

                    u12(false)

                    ;(setupPushNotificationsUpsell.ShouldShowUpsell(NotificationsUpsellConstants.ModalKey.PushUpsellChat)):andThen(function(a1)
                        -- Line: 79
                        -- upvalues: IXPService (upval), AppUserLayers (upval), default (upval)
                        -- upvalues: PushUpsellEventConfig (upval), ModalEventConstants (upval)
                        -- upvalues: setupPushNotificationsUpsell (upval), NotificationsUpsellConstants (upval)
                        if not a1 then
                            return
                        end

                        IXPService:LogUserLayerExposure(AppUserLayers.SocialAppChat)

                        local v1 = default
                        local v2 = PushUpsellEventConfig
                        local v3 = {}
                        v3[ModalEventConstants.ActionType] = ModalEventConstants.ShouldRequest
                        v3[ModalEventConstants.EntryPoint] = "ChatConversation"

                        v1:logRobloxTelemetryEvent(
                            v2,
                            {},
                            v3,
                            ModalEventConstants.ModalContextPushEduUpsell
                        )

                        setupPushNotificationsUpsell.OpenModal(NotificationsUpsellConstants.ModalKey.PushUpsellChat, true, "ChatConversation")
                    end)
                end
            end
        end,
        v1
    )
end