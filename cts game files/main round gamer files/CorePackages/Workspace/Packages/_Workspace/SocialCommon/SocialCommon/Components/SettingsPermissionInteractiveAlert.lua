-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.SettingsPermissionInteractiveAlert
-- Decompile time: 44.63 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local MessageBusService = game:GetService("MessageBusService")
local AppStorageService = game:GetService("AppStorageService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local LinkingProtocol = require(Parent.LinkingProtocol)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local Dash = require(Parent.Dash)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol
local default = LinkingProtocol.LinkingProtocol.default
local SettingsRoute = LinkingProtocol.Enums.SettingsRoute
local Dialog = Foundation.Dialog
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local FFlagEnableRetryForLinkingProtocolFetch = require(Parent.SharedFlags).FFlagEnableRetryForLinkingProtocolFetch
local FIntLinkingProtocolFetchRetries = require(Parent.SharedFlags).FIntLinkingProtocolFetchRetries
local FIntLinkingProtocolFetchTimeoutMS = require(Parent.SharedFlags).FIntLinkingProtocolFetchTimeoutMS
local FFlagQRInSearchScanner = require(Parent.SharedFlags).FFlagQRInSearchScanner
local u91 = if not require(Parent.SharedFlags).FFlagRegisterQRCodeKeyInEngine then
    "ScreenshotEventTracking"
else
    "ProfileQrCodeCameraSettingsModalSeen"
local MessageId = MessageBusService:GetMessageId("Realtime", "appResume")
local u98 = {}
u98.SettingsPermissionInteractiveAlertButtonClick = {
    context = "settingsPermissionInteractiveAlert",
    eventType = EventTypes.ButtonClick,
    formatRulesForAdditionalInfo = {settingsRoute = Dash.identity, btn = Dash.identity},
}
u98.SettingsPermissionInteractiveAlertImpression = {
    context = "settingsPermissionInteractiveAlert",
    eventType = EventTypes.SettingsPermissionInteractiveAlertImpression,
    formatRulesForAdditionalInfo = {settingsRoute = Dash.identity, settingsAppAvailable = Dash.identity},
}
local u111 = {}
u111[SettingsRoute.Camera] = PermissionsProtocol.Permissions.CAMERA_ACCESS
u111[SettingsRoute.Contacts] = PermissionsProtocol.Permissions.CONTACTS_ACCESS

return function(a1)
    -- Line: 85
    -- upvalues: useDispatch (val), React (val), AnalyticsFactory (val), u98 (val), DefaultAnalyticsService (val)
    -- upvalues: FFlagQRInSearchScanner (val), FFlagEnableRetryForLinkingProtocolFetch (val)
    -- upvalues: FIntLinkingProtocolFetchRetries (val), default (val), FIntLinkingProtocolFetchTimeoutMS (val)
    -- upvalues: AppStorageService (val), u91 (val), MessageBusService (val), MessageId (val), PermissionsProtocol (val)
    -- upvalues: u111 (val), useAppPolicy (val), useLocalization (val), SettingsRoute (val), ButtonVariant (val)
    -- upvalues: Dialog (val), DialogSize (val), View (val), Text (val), Orientation (val)
    -- types: a1: table
    local Content, Root, Text_2, createElement, createElement_3, createElement_4, createElement_5, createElement_6,
        useCallback_2, useCallback_3, useCallback_4, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15,
        v16, v17, v18
    local u2 = useDispatch()
    local settingsRoute = a1.settingsRoute

    if not settingsRoute then
        settingsRoute = a1.navigation

        if settingsRoute then
            settingsRoute = a1.navigation.getParam("settingsRoute")
        end
    end

    local source = a1.source

    if not source then
        source = a1.navigation

        if source then
            source = a1.navigation.getParam("source")
        end
    end

    local useCallback = React.useCallback
    local v19 = {u2, a1.closeCentralOverlayThunk, a1.navigation}
    local u26 = useCallback(
        function() -- Line: 92; upvalues: a1 (val), u2 (val)
            if a1.closeCentralOverlayThunk then
                return (u2(a1.closeCentralOverlayThunk()))
            end

            return a1.navigation and a1.navigation.pop()
        end,
        v19
    )
    local u31 = React.useMemo(function()
        -- Line: 99
        -- upvalues: AnalyticsFactory (upval), u98 (upval), DefaultAnalyticsService (upval)
        -- upvalues: FFlagQRInSearchScanner (upval), source (val)
        return AnalyticsFactory.setUpAnalyticsFactory({
            eventLists = {EventStream = u98},
            analyticsImpl = {EventStream = DefaultAnalyticsService.EventStream},
            staticInfoForAllEvents = if not FFlagQRInSearchScanner then nil else {source = source},
        })()
    end)
    local u70 = false
    local u71 = nil
    local u74 = nil

    if u74 == nil then
        if not FFlagEnableRetryForLinkingProtocolFetch then
            v18, v1 = default:supportsSwitchToSettingsApp(settingsRoute):await()
            u70 = v18
            u71 = v1
        else
            v18 = FIntLinkingProtocolFetchRetries

            for i = 0, v18 do
                v3 = task.spawn(function()
                    -- Line: 129
                    -- upvalues: u70 (ref), u71 (ref), default (upval), settingsRoute (val)
                    local v1, v2 = default:supportsSwitchToSettingsApp(settingsRoute):await()
                    u70 = v1
                    u71 = v2
                end)
                task.wait(FIntLinkingProtocolFetchTimeoutMS / 1000)
                task.cancel(v3)

                if u71 ~= nil then
                    u74 = u70 and u71
                    React.useEffect(
                        function()
                            -- Line: 146
                            -- upvalues: u31 (val), settingsRoute (val), u74 (ref), AppStorageService (upval)
                            -- upvalues: u91 (upval), MessageBusService (upval), MessageId (upval)
                            -- upvalues: PermissionsProtocol (upval), u111 (upval), u26 (val)
                            u31.fireAnalyticsEvent(
                                "SettingsPermissionInteractiveAlertImpression",
                                {settingsRoute = settingsRoute, settingsAppAvailable = u74}
                            )

                            AppStorageService:SetItem(u91, "true")
                            AppStorageService:Flush()

                            local u24 = MessageBusService:Subscribe(
                                MessageId,
                                function()
                                    -- Line: 155
                                    -- upvalues: PermissionsProtocol (upval), u111 (upval), settingsRoute (upval)
                                    -- upvalues: u26 (upval)
                                    (PermissionsProtocol.default:hasPermissions({u111[settingsRoute]})):andThen(function(a1)
                                        -- Line: 160
                                        -- upvalues: PermissionsProtocol (upval), u26 (upval)
                                        if a1
                                            and a1.status == PermissionsProtocol.Status.AUTHORIZED then
                                            u26()
                                        end
                                    end)
                                end,
                                false,
                                true
                            )

                            return function() -- Line: 167; upvalues: u24 (val)
                                u24:Disconnect()
                            end
                        end,
                        {}
                    )

                    v18 = useAppPolicy(function(a1) -- Line: 172
                        return a1.getShouldShowSettingsPermissionsAdditionalInstructions()
                    end)
                    v1 = u74
                    v2 = useLocalization({
                        ok = "Feature.SettingsHub.Action.Ok",
                        additionalInstructionsContactsDeeplinkSupported = "Feature.SettingsHub.Description.ContactsPermissionAndroid",
                        additionalInstructionsContactsDeeplinkNotSupported = "Feature.SettingsHub.Description.ContactsPermissionAndroidDeeplinkNotSupported",
                        additionalInstructionsCameraDeeplinkSupported = "Feature.SettingsHub.Description.QRCodeCameraPermissionAndroid",
                        additionalInstructionsCameraDeeplinkNotSupported = "Feature.SettingsHub.Description.QRCodeCameraPermissionAndroidDeeplinkNotSupported",
                        notNow = if not v1 then "Feature.SettingsHub.Action.NotNow" else "CommonUI.Controls.Action.Cancel",
                        openSettings = if not v1 then
                            "Feature.SettingsHub.Action.OpenSettings"
                        else
                            "Feature.SettingsHub.Action.AllowInSettings",
                        titleCamera = if not v1 then
                            "Feature.SettingsHub.Prompt.NeedCameraAccess"
                        else
                            "Feature.SettingsHub.Prompt.AllowAccessToCamera",
                        titleContacts = if not v1 then
                            "Feature.SettingsHub.Prompt.NeedContactsAccess"
                        else
                            "Feature.SettingsHub.Prompt.AllowAccessToContacts",
                        bodyTextCamera = if not v1 then
                            "Feature.SettingsHub.Description.QRCodeCameraPermissionIOS"
                        else
                            "Feature.SettingsHub.Description.CameraPermissionRequestQRCode",
                        bodyTextContacts = if not v1 then
                            "Feature.SettingsHub.Description.ContactsPermissionIOS"
                        else
                            "Feature.SettingsHub.Description.ContactsPermissionRequest",
                    })
                    v3 = {}
                    v3[SettingsRoute.Camera] = v2.titleCamera
                    v3[SettingsRoute.Contacts] = v2.titleContacts
                    v4 = {}
                    v4[SettingsRoute.Camera] = v2.bodyTextCamera
                    v4[SettingsRoute.Contacts] = v2.bodyTextContacts
                    v5 = {}
                    v5[SettingsRoute.Contacts] = {
                        deepLinkSupported = v2.additionalInstructionsContactsDeeplinkSupported,
                        deepLinkNotSupported = v2.additionalInstructionsContactsDeeplinkNotSupported,
                    }
                    v5[SettingsRoute.Camera] = {
                        deepLinkSupported = v2.additionalInstructionsCameraDeeplinkSupported,
                        deepLinkNotSupported = v2.additionalInstructionsCameraDeeplinkNotSupported,
                    }
                    useCallback_2 = React.useCallback
                    v8 = {a1.navigation}
                    v6 = useCallback_2(
                        function() -- Line: 227; upvalues: u31 (val), settingsRoute (val), u26 (val)
                            u31.fireAnalyticsEvent(
                                "SettingsPermissionInteractiveAlertButtonClick",
                                {btn = "notNow", settingsRoute = settingsRoute}
                            )
                            return u26()
                        end,
                        v8
                    )
                    useCallback_3 = React.useCallback
                    v9 = {a1.navigation}
                    v7 = useCallback_3(
                        function() -- Line: 235; upvalues: u31 (val), settingsRoute (val), u26 (val)
                            u31.fireAnalyticsEvent(
                                "SettingsPermissionInteractiveAlertButtonClick",
                                {btn = "ok", settingsRoute = settingsRoute}
                            )
                            return u26()
                        end,
                        v9
                    )
                    useCallback_4 = React.useCallback
                    v10 = {a1.navigation}
                    v8 = useCallback_4(
                        function() -- Line: 243; upvalues: u31 (val), settingsRoute (val), default (upval)
                            u31.fireAnalyticsEvent(
                                "SettingsPermissionInteractiveAlertButtonClick",
                                {btn = "openSettings", settingsRoute = settingsRoute}
                            )
                            return default:switchToSettingsApp(settingsRoute)
                        end,
                        v10
                    )

                    if not u74 then
                        v9 = {
                            {
                                text = v2.ok,
                                variant = ButtonVariant.Emphasis,
                                onActivated = v7,
                            },
                        }
                    else
                        v9 = {
                            {
                                text = v2.openSettings,
                                variant = ButtonVariant.Emphasis,
                                onActivated = v8,
                            },
                            {
                                text = v2.notNow,
                                variant = ButtonVariant.Standard,
                                onActivated = v6,
                            },
                        }
                    end

                    createElement = React.createElement
                    Root = Dialog.Root
                    v11 = {hasBackdrop = false, disablePortal = true, size = DialogSize.Small}
                    v12 = {
                        DialogTitle = React.createElement(
                            Dialog.Title,
                            {LayoutOrder = 1, text = v3[settingsRoute]}
                        ),
                    }
                    createElement_3 = React.createElement
                    Content = Dialog.Content
                    v13 = {}
                    createElement_4 = React.createElement
                    v14 = {}
                    createElement_5 = React.createElement
                    Text_2 = Dialog.Text
                    v16 = {LayoutOrder = 1, Text = v4[settingsRoute]}
                    v14.BodyText = createElement_5(Text_2, v16)

                    if not v18 then
                        v15 = nil
                    else
                        createElement_6 = React.createElement
                        v16 = {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
                        }
                        v17 = v5[settingsRoute]
                        v16.Text = v17[if not u74 then "deepLinkNotSupported" else "deepLinkSupported"]
                        v15 = createElement_6(Text, v16)
                    end

                    v14.AdditionalInstructions = v15
                    v13.Body = createElement_4(
                        View,
                        {tag = "col gap-small size-full-0 auto-y"},
                        v14
                    )
                    v12.DialogContent = createElement_3(
                        Content,
                        {LayoutOrder = 2},
                        v13
                    )
                    v12.DialogActions = React.createElement(
                        Dialog.Actions,
                        {LayoutOrder = 3, orientation = Orientation.Vertical, actions = v9}
                    )

                    return (createElement(Root, v11, v12))
                end
            end
        end

        u74 = u70 and u71
    end

    React.useEffect(
        function()
            -- Line: 146
            -- upvalues: u31 (val), settingsRoute (val), u74 (ref), AppStorageService (upval), u91 (upval)
            -- upvalues: MessageBusService (upval), MessageId (upval), PermissionsProtocol (upval), u111 (upval)
            -- upvalues: u26 (val)
            u31.fireAnalyticsEvent(
                "SettingsPermissionInteractiveAlertImpression",
                {settingsRoute = settingsRoute, settingsAppAvailable = u74}
            )

            AppStorageService:SetItem(u91, "true")
            AppStorageService:Flush()

            local u24 = MessageBusService:Subscribe(
                MessageId,
                function()
                    -- Line: 155
                    -- upvalues: PermissionsProtocol (upval), u111 (upval), settingsRoute (upval), u26 (upval)
                    (PermissionsProtocol.default:hasPermissions({u111[settingsRoute]})):andThen(function(a1)
                        -- Line: 160
                        -- upvalues: PermissionsProtocol (upval), u26 (upval)
                        if a1 and a1.status == PermissionsProtocol.Status.AUTHORIZED then
                            u26()
                        end
                    end)
                end,
                false,
                true
            )

            return function() -- Line: 167; upvalues: u24 (val)
                u24:Disconnect()
            end
        end,
        {}
    )

    v18 = useAppPolicy(function(a1) -- Line: 172
        return a1.getShouldShowSettingsPermissionsAdditionalInstructions()
    end)
    v1 = u74
    v2 = useLocalization({
        ok = "Feature.SettingsHub.Action.Ok",
        additionalInstructionsContactsDeeplinkSupported = "Feature.SettingsHub.Description.ContactsPermissionAndroid",
        additionalInstructionsContactsDeeplinkNotSupported = "Feature.SettingsHub.Description.ContactsPermissionAndroidDeeplinkNotSupported",
        additionalInstructionsCameraDeeplinkSupported = "Feature.SettingsHub.Description.QRCodeCameraPermissionAndroid",
        additionalInstructionsCameraDeeplinkNotSupported = "Feature.SettingsHub.Description.QRCodeCameraPermissionAndroidDeeplinkNotSupported",
        notNow = if not v1 then "Feature.SettingsHub.Action.NotNow" else "CommonUI.Controls.Action.Cancel",
        openSettings = if not v1 then "Feature.SettingsHub.Action.OpenSettings" else "Feature.SettingsHub.Action.AllowInSettings",
        titleCamera = if not v1 then
            "Feature.SettingsHub.Prompt.NeedCameraAccess"
        else
            "Feature.SettingsHub.Prompt.AllowAccessToCamera",
        titleContacts = if not v1 then
            "Feature.SettingsHub.Prompt.NeedContactsAccess"
        else
            "Feature.SettingsHub.Prompt.AllowAccessToContacts",
        bodyTextCamera = if not v1 then
            "Feature.SettingsHub.Description.QRCodeCameraPermissionIOS"
        else
            "Feature.SettingsHub.Description.CameraPermissionRequestQRCode",
        bodyTextContacts = if not v1 then
            "Feature.SettingsHub.Description.ContactsPermissionIOS"
        else
            "Feature.SettingsHub.Description.ContactsPermissionRequest",
    })
    v3 = {}
    v3[SettingsRoute.Camera] = v2.titleCamera
    v3[SettingsRoute.Contacts] = v2.titleContacts
    v4 = {}
    v4[SettingsRoute.Camera] = v2.bodyTextCamera
    v4[SettingsRoute.Contacts] = v2.bodyTextContacts
    v5 = {}
    v5[SettingsRoute.Contacts] = {
        deepLinkSupported = v2.additionalInstructionsContactsDeeplinkSupported,
        deepLinkNotSupported = v2.additionalInstructionsContactsDeeplinkNotSupported,
    }
    v5[SettingsRoute.Camera] = {
        deepLinkSupported = v2.additionalInstructionsCameraDeeplinkSupported,
        deepLinkNotSupported = v2.additionalInstructionsCameraDeeplinkNotSupported,
    }
    useCallback_2 = React.useCallback
    v8 = {a1.navigation}
    v6 = useCallback_2(
        function() -- Line: 227; upvalues: u31 (val), settingsRoute (val), u26 (val)
            u31.fireAnalyticsEvent(
                "SettingsPermissionInteractiveAlertButtonClick",
                {btn = "notNow", settingsRoute = settingsRoute}
            )
            return u26()
        end,
        v8
    )
    useCallback_3 = React.useCallback
    v9 = {a1.navigation}
    v7 = useCallback_3(
        function() -- Line: 235; upvalues: u31 (val), settingsRoute (val), u26 (val)
            u31.fireAnalyticsEvent(
                "SettingsPermissionInteractiveAlertButtonClick",
                {btn = "ok", settingsRoute = settingsRoute}
            )
            return u26()
        end,
        v9
    )
    useCallback_4 = React.useCallback
    v10 = {a1.navigation}
    v8 = useCallback_4(
        function() -- Line: 243; upvalues: u31 (val), settingsRoute (val), default (upval)
            u31.fireAnalyticsEvent(
                "SettingsPermissionInteractiveAlertButtonClick",
                {btn = "openSettings", settingsRoute = settingsRoute}
            )
            return default:switchToSettingsApp(settingsRoute)
        end,
        v10
    )

    if not u74 then
        v9 = {{text = v2.ok, variant = ButtonVariant.Emphasis, onActivated = v7}}
    else
        v9 = {
            {text = v2.openSettings, variant = ButtonVariant.Emphasis, onActivated = v8},
            {text = v2.notNow, variant = ButtonVariant.Standard, onActivated = v6},
        }
    end

    createElement = React.createElement
    Root = Dialog.Root
    v11 = {hasBackdrop = false, disablePortal = true}
    v11.size = DialogSize.Small
    v12 = {}
    v12.DialogTitle = React.createElement(
        Dialog.Title,
        {LayoutOrder = 1, text = v3[settingsRoute]}
    )
    createElement_3 = React.createElement
    Content = Dialog.Content
    v13 = {}
    createElement_4 = React.createElement
    v14 = {}
    createElement_5 = React.createElement
    Text_2 = Dialog.Text
    v16 = {LayoutOrder = 1, Text = v4[settingsRoute]}
    v14.BodyText = createElement_5(Text_2, v16)

    if not v18 then
        v15 = nil
    else
        createElement_6 = React.createElement
        v16 = {
            LayoutOrder = 2,
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
        }
        v17 = v5[settingsRoute]
        v16.Text = v17[if not u74 then "deepLinkNotSupported" else "deepLinkSupported"]
        v15 = createElement_6(Text, v16)
    end

    v14.AdditionalInstructions = v15
    v13.Body = createElement_4(
        View,
        {tag = "col gap-small size-full-0 auto-y"},
        v14
    )
    v12.DialogContent = createElement_3(
        Content,
        {LayoutOrder = 2},
        v13
    )
    v12.DialogActions = React.createElement(
        Dialog.Actions,
        {LayoutOrder = 3, orientation = Orientation.Vertical, actions = v9}
    )

    return (createElement(Root, v11, v12))
end