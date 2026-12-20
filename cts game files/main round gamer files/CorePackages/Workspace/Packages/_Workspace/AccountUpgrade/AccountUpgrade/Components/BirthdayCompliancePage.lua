-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Components.BirthdayCompliancePage
-- Decompile time: 13.24 ms

local AppStorageService = game:GetService("AppStorageService")
local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Style = require(Parent.Style)
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local AuthCommon = require(Parent.AuthCommon)
local AuthBackgroundContainer = AuthCommon.Components.AuthBackgroundContainer
local useOpenDisclaimerLinks = AuthCommon.Hooks.useOpenDisclaimerLinks
local isLoggedOutUserId = AuthCommon.Utils.isLoggedOutUserId
local updateLoginEntryData = AuthCommon.Utils.updateLoginEntryData
local User = AuthCommon.Thunks.User
local AuthLocalStorageKeys = AuthCommon.Enums.AuthLocalStorageKeys
local LogoutReasonNames = AuthCommon.Enums.LogoutReasonNames
local FFlagAccountUpgradeHideAccountOnSignOut = require(AccountUpgrade.Flags.FFlagAccountUpgradeHideAccountOnSignOut)
local FFlagAccountUpgradeOAuthDialogFitsContent = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthDialogFitsContent)
local FFlagAccountUpgradeDialogDarkTheme = require(AccountUpgrade.Flags.FFlagAccountUpgradeDialogDarkTheme)
local AccountUpgradeAppShellFlow = require(AccountUpgrade.AppShell.AccountUpgradeAppShellFlow)
local AccountUpgradeFlow = require(AccountUpgrade.AccountUpgradeFlow)
local AccountUpgradePage = require(AccountUpgrade.MobilePage.AccountUpgradePage)
local FFlagAccountUpgradeFullPageOnPhone = require(AccountUpgrade.MobilePage.FFlagAccountUpgradeFullPageOnPhone)
local useMobilePage = require(AccountUpgrade.MobilePage.useMobilePage)

require(AccountUpgrade.Components.useAccountUpgradeViewModel)

local OAuth = AccountUpgradeFlow.OAuth
local View = Foundation.View
local u78 = {
    themeName = Foundation.Enums.ColorMode.Dark,
    fontName = Style.Constants.FontName.Gotham,
}
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)

local function renderLandingArt() -- Line: 60; upvalues: React (val), AuthBackgroundContainer (val)
    return React.createElement(AuthBackgroundContainer)
end

return function(a1)
    -- Line: 65
    -- upvalues: useDispatch (val), useRoactService (val), RoactServiceTags (val), useSelector (val), React (val)
    -- upvalues: useStore (val), FFlagAccountUpgradeHideAccountOnSignOut (val), User (val), LogoutReasonNames (val)
    -- upvalues: updateLoginEntryData (val), AppStorageService (val), AuthLocalStorageKeys (val)
    -- upvalues: FFlagAccountUpgradeOAuthDialogFitsContent (val), useOpenDisclaimerLinks (val), isLoggedOutUserId (val)
    -- upvalues: FFlagAccountUpgradeFullPageOnPhone (val), useMobilePage (val), AccountUpgradePage (val), OAuth (val)
    -- upvalues: AccountUpgradeAppShellFlow (val), FFlagAccountUpgradeDialogDarkTheme (val), View (val), Style (val)
    -- upvalues: u78 (val), FullscreenPageWithSafeArea (val), renderLandingArt (val)
    -- types: a1: table
    local v1
    local u2 = useDispatch()
    local u6 = useRoactService(RoactServiceTags.RoactNetworking)
    local u10 = useRoactService(RoactServiceTags.AppGuiService)
    local v2 = useSelector(function(a1) -- Line: 70
        local v1 = if not a1.Users then
            nil
        else
            if not a1.LocalUserId then nil else a1.Users[a1.LocalUserId]

        if v1 then
            return v1.name
        end

        return nil
    end)
    local refreshUserAccess = a1.refreshUserAccess
    local v3 = {u2, refreshUserAccess, u6}
    local v4 = React.useCallback(
        function() -- Line: 79; upvalues: u2 (val), refreshUserAccess (val), u6 (val)
            u2(refreshUserAccess(u6))
        end,
        v3
    )
    local u24 = a1.refreshUserAccessAfterUpgrade or refreshUserAccess
    local v5 = {u2, u24, u6}
    v3 = React.useCallback(
        function() -- Line: 85; upvalues: u2 (val), u24 (val), u6 (val)
            u2(u24(u6))
        end,
        v5
    )
    local u34 = useStore()
    local LogoutThunk = a1.LogoutThunk
    local v6 = {u2, LogoutThunk, u6, u10, u34}
    local v7 = React.useMemo(
        function()
            -- Line: 91
            -- upvalues: LogoutThunk (val), u34 (val), FFlagAccountUpgradeHideAccountOnSignOut (upval), User (upval)
            -- upvalues: u2 (val), u6 (val), u10 (val), LogoutReasonNames (upval), updateLoginEntryData (upval)
            -- upvalues: AppStorageService (upval), AuthLocalStorageKeys (upval)
            if LogoutThunk == nil then
                return nil
            end

            return function()
                -- Line: 95
                -- upvalues: u34 (upval), FFlagAccountUpgradeHideAccountOnSignOut (upval), User (upval), u2 (upval)
                -- upvalues: LogoutThunk (upval), u6 (upval), u10 (upval), LogoutReasonNames (upval)
                -- upvalues: updateLoginEntryData (upval), AppStorageService (upval), AuthLocalStorageKeys (upval)
                local LocalUserId = u34:getState().LocalUserId
                local username = if not FFlagAccountUpgradeHideAccountOnSignOut then
                    nil
                else
                    User.fromLocalStorage().username

                u2(LogoutThunk(u6, u10, LogoutReasonNames.Moderation))

                if FFlagAccountUpgradeHideAccountOnSignOut then
                    updateLoginEntryData(
                        tostring(LocalUserId),
                        {showInAccountPicker = false}
                    )

                    if AppStorageService:GetItem(AuthLocalStorageKeys.CredentialValue) == username then
                        AppStorageService:SetItem(AuthLocalStorageKeys.CredentialValue, "")
                        AppStorageService:Flush()
                    end
                end
            end
        end,
        v6
    )
    local v8 = nil

    if FFlagAccountUpgradeOAuthDialogFitsContent then
        local u49 = useOpenDisclaimerLinks()
        v1 = {u49}
        v8 = React.useCallback(
            function(a1) -- Line: 114; upvalues: u49 (val)
                if a1 == "terms" then
                    u49.openTerms()
                    return
                end

                u49.openPrivacy()
            end,
            v1
        )
    end

    local setDarkThemeOverride = a1.setDarkThemeOverride
    local clearThemeOverride = a1.clearThemeOverride
    local v9 = {u34, setDarkThemeOverride, clearThemeOverride}

    React.useEffect(
        function()
            -- Line: 125
            -- upvalues: setDarkThemeOverride (val), clearThemeOverride (val), isLoggedOutUserId (upval), u34 (val)
            if setDarkThemeOverride then
                setDarkThemeOverride()
            end

            return function()
                -- Line: 129
                -- upvalues: clearThemeOverride (upval), isLoggedOutUserId (upval), u34 (upval)
                if clearThemeOverride and not isLoggedOutUserId(u34:getState().LocalUserId) then
                    clearThemeOverride()
                end
            end
        end,
        v9
    )

    local v10 = nil

    if FFlagAccountUpgradeFullPageOnPhone then
        v10 = useMobilePage()
    end

    if v10 then
        return React.createElement(
            AccountUpgradePage,
            {
                flow = OAuth,
                currentUsername = v2,
                onSignOut = v7,
                onLegalLinkSelected = v8,
                onComplete = v3,
                onUnrecoverableFailure = v4,
            }
        )
    end

    v1 = React.createElement(
        AccountUpgradeAppShellFlow,
        {
            hasBackdrop = true,
            flow = OAuth,
            currentUsername = v2,
            onSignOut = v7,
            onLegalLinkSelected = v8,
            onComplete = v3,
            onUnrecoverableFailure = v4,
        }
    )

    if FFlagAccountUpgradeDialogDarkTheme then
        v1 = React.createElement(
            View,
            {tag = "size-full"},
            {
                Theme = React.createElement(
                    Style.UiModeStyleProvider,
                    {style = u78},
                    {Flow = v1}
                ),
            }
        )
    end

    return React.createElement(
        FullscreenPageWithSafeArea,
        {includeStatusBar = true, renderFullscreenBackground = renderLandingArt},
        {Flow = v1}
    )
end