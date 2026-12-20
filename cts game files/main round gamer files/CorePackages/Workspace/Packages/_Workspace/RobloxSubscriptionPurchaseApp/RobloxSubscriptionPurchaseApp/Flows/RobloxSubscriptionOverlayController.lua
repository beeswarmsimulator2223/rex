-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Flows.RobloxSubscriptionOverlayController
-- Decompile time: 14.17 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local SignalsReact = require(Parent.SignalsReact)
local Style = require(Parent.Style)
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local useSelectedTheme = require(Parent.RoactUtils).Hooks.useSelectedTheme
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme
local FoundationProvider = (require(Parent.Foundation)).FoundationProvider
local UIBlox = require(Parent.UIBlox)
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local CursorProvider = UIBlox.App.SelectionCursor.CursorProvider
local Localization = require(Parent.AppLocales).Localization
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider
local ProviderContainer = require(Parent.RoactUtils).Components.ProviderContainer
local RobloxSubscriptionContainer = require(RobloxSubscriptionPurchaseApp.Components.RobloxSubscriptionContainer)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local FFlagSubscriptionPurchaseFollowsAppTheme = (require(Parent.SharedFlags)).FFlagSubscriptionPurchaseFollowsAppTheme
local FFlagAppClassicThemeGreenButtonColors = Style.FFlagAppClassicThemeGreenButtonColors
local u74 = nil
local u75 = {Rodux.thunkMiddleware}

local function close() -- Line: 45; upvalues: u74 (ref)
    if u74 then
        u74()

        u74 = nil
    end
end

local function ThemedOverlay(a1)
    -- Line: 52
    -- upvalues: useSelectedTheme (val), FFlagSubscriptionPurchaseFollowsAppTheme (val), SignalsReact (val), Style (val)
    -- upvalues: React (val), Rodux (val), u75 (val), RoactRodux (val), StyleProviderWithDefaultTheme (val)
    -- upvalues: LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: SelectionCursorProvider (val), CursorProvider (val), FFlagAppClassicThemeGreenButtonColors (val)
    -- upvalues: FoundationProvider (val), ProviderContainer (val), RobloxSubscriptionContainer (val)
    -- types: a1: table
    local u2 = useSelectedTheme()
    local v1 = if not FFlagSubscriptionPurchaseFollowsAppTheme then
        nil
    else
        SignalsReact.useSignalState(Style.AppFoundationThemeName.getAppFoundationThemeName)
    local u15 = React.useMemo(
        function() -- Line: 58; upvalues: Rodux (upval), u75 (upval)
            return Rodux.Store.new(
                Rodux.combineReducers({}),
                nil,
                u75
            )
        end,
        {}
    )
    local v2 = {u2, u15}
    local v3 = React.useMemo(
        function()
            -- Line: 62
            -- upvalues: RoactRodux (upval), u15 (val), StyleProviderWithDefaultTheme (upval), u2 (val)
            -- upvalues: LocalizationProvider (upval), Localization (upval), LocalizationService (upval)
            -- upvalues: SelectionCursorProvider (upval), CursorProvider (upval)
            local v1 = {}
            table.insert(
                v1,
                {class = RoactRodux.StoreProvider, props = {store = u15}}
            )

            table.insert(
                v1,
                {
                    class = StyleProviderWithDefaultTheme,
                    props = {withUiModeSupport = false, withDarkTheme = u2 ~= "light"},
                }
            )

            table.insert(
                v1,
                {
                    class = LocalizationProvider,
                    props = {
                        localization = Localization.new(LocalizationService.RobloxLocaleId),
                    },
                }
            )

            table.insert(
                v1,
                {class = SelectionCursorProvider, props = {}}
            )

            table.insert(
                v1,
                {class = CursorProvider, props = {}}
            )

            return v1
        end,
        v2
    )
    local v4 = if u2 ~= "light" then "Dark" else "Light"
    v2 = if not FFlagSubscriptionPurchaseFollowsAppTheme then
        nil
    else
        if not FFlagAppClassicThemeGreenButtonColors then
            nil
        else
            Style.getClassicThemeTokenOverrides(v1, v4)
    local createElement = React.createElement
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {}
    local createElement_3 = React.createElement
    local v7 = {title = a1.params and a1.params.title or nil}
    v7.message = a1.params and a1.params.message or nil
    v7.onClose = a1.onClose
    v6.Sheet = createElement_3(RobloxSubscriptionContainer, v7)
    v5.Providers = createElement_2(
        ProviderContainer,
        {providers = v3},
        v6
    )

    return createElement(
        FoundationProvider,
        {colorMode = v4, themeName = v1, tokenOverrides = v2},
        v5
    )
end

return {
    render = function(a1)
        -- Line: 107
        -- upvalues: RobloxSubscriptionStore (val), ReactRoblox (val), React (val), ThemedOverlay (val), close (val)
        -- upvalues: u74 (ref)
        -- types: a1: table?
        local v1 = RobloxSubscriptionStore.get()
        v1.triggerUnmountUI()

        local Folder = Instance.new("Folder")
        Folder.Name = "RobloxSubscriptionPurchaseOverlay"
        Folder.Parent = game:GetService("CoreGui")
        local u18 = ReactRoblox.createRoot(Folder)

        u18:render(
            (React.createElement(
                ThemedOverlay,
                {params = a1, onClose = close}
            ))
        )

        local function cleanup() -- Line: 121; upvalues: u18 (val), Folder (val)
            u18:unmount()
            Folder:Destroy()
        end

        u74 = cleanup

        v1.setOnUnmountUI(cleanup)

        return cleanup
    end,
    close = close,
}