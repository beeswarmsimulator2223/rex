-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStartup.AppStartup.Components.StartupMessage.useStartupMessageProps
-- Decompile time: 13.05 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("AppStartup").Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local AppLogging = require(Parent.RoactServiceTags).AppLogging
local AppAppLifecycleObserverService = require(Parent.RoactServiceTags).AppAppLifecycleObserverService
local AppStartupMessageService = require(Parent.RoactServiceTags).AppStartupMessageService
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDesignTokens = require(Parent.Style).useDesignTokens
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local StartupMessageLocalizationKeys = require(script.Parent.StartupMessageLocalizationKeys)
local u92 = game:DefineFastFlag("ShowStartupMessageOnUnhide", false)
local u98 = game:DefineFastFlag("StartupMessagePassOsVersionParams", false)
local u104 = game:DefineFastFlag("StartupMessageValidateLocalizationKeys", false)
local EngineFeature = game:GetEngineFeature("StartupMessageActionButtonEnabled")

local function selectScreenSize(a1) -- Line: 33
    return a1.ScreenSize
end

local function isKnownLocalizationKey(a1)
    -- Line: 37
    -- upvalues: StartupMessageLocalizationKeys (val)
    -- types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = StartupMessageLocalizationKeys[a1] == true
    end

    return v1
end

return function()
    -- Line: 41
    -- upvalues: useRoactService (val), AppLinking (val), AppLogging (val), u92 (val)
    -- upvalues: AppAppLifecycleObserverService (val), AppStartupMessageService (val), useSelector (val)
    -- upvalues: selectScreenSize (val), useDispatch (val), useDesignTokens (val), React (val), u104 (val)
    -- upvalues: StartupMessageLocalizationKeys (val), EngineFeature (val), Dash (val), useLocalization (val)
    -- upvalues: LocalizationService (val), u98 (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), useAppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val)
    local v1
    local u2 = useRoactService(AppLinking)
    local u5 = useRoactService(AppLogging)
    local u10 = if not u92 then nil else useRoactService(AppAppLifecycleObserverService)
    local u13 = useRoactService(AppStartupMessageService)
    local v2 = useSelector(selectScreenSize)
    local u18 = useDispatch()
    local v3 = useDesignTokens(function(a1) -- Line: 50
        return a1.Color.Common.Scrim
    end)
    local v4, u26 = React.useState(false)
    local u30, u31 = React.useState(false)
    local u38 = if not u92 then
        nil
    else
        React.useCallback(
            function() -- Line: 57; upvalues: u26 (val), u31 (val)
                u26(false)
                u31(false)
            end,
            {}
        )

    if u92 then
        v1 = {u10, u38}
        React.useEffect(
            function() -- Line: 64; upvalues: u10 (val), u38 (val)
                if not u10 then
                    return
                end

                local u6 = u10.OnUnhide:Connect(u38)

                return function() -- Line: 70; upvalues: u6 (val)
                    if u6 then
                        u6:Disconnect()
                    end
                end
            end,
            v1
        )
    end

    local v5 = u13:getStartupMessage()
    local u119 = false

    if u104 and v5 then
        local titleLocalizationKey = v5.titleLocalizationKey
        v1 = false

        if titleLocalizationKey ~= nil then
            v1 = StartupMessageLocalizationKeys[titleLocalizationKey] == true
        end

        if not v1 then
            v5 = nil
            u119 = true
        else
            local bodyLocalizationKey = v5.bodyLocalizationKey
            v1 = false

            if bodyLocalizationKey ~= nil then
                v1 = StartupMessageLocalizationKeys[bodyLocalizationKey] == true
            end

            if not v1 then
                v5 = nil
                u119 = true
            end
        end
    end

    local u83 = if not v5 then false else not v4
    local v6 = v5 or {}
    local titleLocalizationKey_2 = v6.titleLocalizationKey
    local bodyLocalizationKey_2 = v6.bodyLocalizationKey
    local actionButtonLocalizationKey = if not EngineFeature then nil else v6.actionButtonLocalizationKey

    if u104 and actionButtonLocalizationKey then
        local v7 = false

        if actionButtonLocalizationKey ~= nil then
            v7 = StartupMessageLocalizationKeys[actionButtonLocalizationKey] == true
        end

        if not v7 then
            actionButtonLocalizationKey = nil
            u119 = true
        end
    end

    local loggingEventName = v6.loggingEventName
    local links = v6.links or {}

    if u104 then
        local v8 = Dash.filter(
            links,
            function(a1) -- Line: 111; upvalues: StartupMessageLocalizationKeys (upval)
                local localizationKey = a1.localizationKey
                local v1 = false

                if localizationKey ~= nil then
                    v1 = StartupMessageLocalizationKeys[localizationKey] == true
                end

                return v1
            end
        )

        if #v8 < #links then
            u119 = true
        end

        links = v8
    end

    local u129 = useLocalization(
        Dash.map(
            links,
            function(a1) -- Line: 120
                return a1.localizationKey
            end
        )
    )
    local v9 = Dash.reduce(
        links,
        function(a1, a2, a3) -- Line: 123; upvalues: Dash (upval), u129 (val)
            return Dash.append(
                a1,
                {{label = u129[a3], url = a2.url}}
            )
        end,
        {}
    )
    local date = v6.date
    local v10 = tonumber(v6.date)

    if v10 then
        date = DateTime.fromUnixTimestamp(v10):FormatUniversalTime("LL", LocalizationService.RobloxLocaleId)
    end

    local v11 = {buttonText = "CommonUI.Messages.Action.Dismiss", titleText = titleLocalizationKey_2}
    local v12 = bodyLocalizationKey_2

    if v12 then
        v12 = {bodyLocalizationKey_2, date = date}
        v12.currentOsVersion = if not u98 then nil else v6.currentOsVersion
        v12.minimumOsVersion = if not u98 then nil else v6.minimumOsVersion
    end

    v11.bodyText = v12
    v11.actionButtonText = actionButtonLocalizationKey
    local v13 = useLocalization(v11)
    v11 = React.useCallback(
        function() -- Line: 151; upvalues: u26 (val)
            u26(true)
        end,
        {}
    )
    local v14 = {u18, u2}
    local v15 = React.useCallback(
        function(a1, a2)
            -- Line: 159
            -- upvalues: u2 (val), AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
            -- upvalues: u18 (val), NavigateDown (upval)
            -- types: a1: string, a2: string
            (u2:isURLRegistered(a1)):andThen(function(a1_2)
                -- Line: 160
                -- upvalues: u2 (upval), a1 (val), AppPage (upval), a2 (val), FFlagSignalsNavP3Dispatch (upval)
                -- upvalues: NavigationCommands (upval), u18 (upval), NavigateDown (upval)
                local v1

                if a1_2 then
                    if not u2:isInternalDlicEnabled() then
                        u2:detectURL(a1)
                        return
                    end

                    v1 = u2:createInternalDlic(a1, u2.DeepLinkSource.LuaInternal)
                    u2:detectDeeplinkIntent(v1)

                    return
                end

                v1 = {name = AppPage.GenericWebPage, detail = a1, extraProps = {title = a2}}

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                    return
                end

                u18(NavigateDown(v1))
            end)
        end,
        v14
    )
    local v16 = useAppFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        isFocusable = not v4,
    })
    local v17 = {u30, u83, loggingEventName}

    React.useEffect(
        function() -- Line: 191; upvalues: u30 (val), u83 (val), loggingEventName (val), u5 (val), u31 (val)
            if not u30 and u83 and loggingEventName then
                u5:logEphemeralCounterEvent({
                    description = "Startup Message Displayed Event",
                    eventName = loggingEventName,
                    backends = {"EphemeralCounter"},
                    lastUpdated = {24, 2, 18},
                })

                u31(true)
            end
        end,
        v17
    )

    v17 = {u119}
    React.useEffect(
        function() -- Line: 203; upvalues: u119 (ref), u5 (val)
            if u119 then
                u5:logEphemeralCounterEvent({
                    eventName = "StartupMessageUnknownLocalizationKey",
                    description = "Startup message, link or action button dropped for a key not in StartupMessageLocalizationKeys",
                    backends = {"EphemeralCounter"},
                    lastUpdated = {26, 12, 3},
                })
            end
        end,
        v17
    )

    return {
        displayStartupMessage = u83,
        screenSize = v2,
        message = v6,
        localizedStrings = v13,
        localizedLinks = v9,
        overlayColor = v3,
        onDismissed = v11,
        onOpenUrl = v15,
        onActionButtonActivated = if not EngineFeature then
            nil
        else
            function() -- Line: 155; upvalues: u13 (val)
                u13:executeActionButton()
            end,
        focusNavRef = v16,
    }
end