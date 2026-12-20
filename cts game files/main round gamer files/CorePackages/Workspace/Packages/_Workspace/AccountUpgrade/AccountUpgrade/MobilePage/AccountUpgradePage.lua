-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.MobilePage.AccountUpgradePage
-- Decompile time: 5.36 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Style = require(Parent.Style)
local useIOSStatusBarStyler = require(Parent.RoactUtils).Hooks.useIOSStatusBarStyler

require(AccountUpgrade.AccountUpgradeFlow)

local AccountUpgradeSurface = require(AccountUpgrade.AccountUpgradeSurface)
require(AccountUpgrade.AppShell.AccountUpgradeAppShellFlow)

local useAccountUpgradeViewModel = require(AccountUpgrade.Components.useAccountUpgradeViewModel)
local isAccountUpgradeErrorUnrecoverable = require(AccountUpgrade.Utils.isAccountUpgradeErrorUnrecoverable)
local AccountUpgradePageView = require(script.Parent.AccountUpgradePageView)
local View = Foundation.View
local u44 = {
    themeName = Foundation.Enums.ColorMode.Dark,
    fontName = Style.Constants.FontName.Gotham,
}

return function(a1)
    -- Line: 47
    -- upvalues: React (val), isAccountUpgradeErrorUnrecoverable (val), useAccountUpgradeViewModel (val)
    -- upvalues: AccountUpgradeSurface (val), useIOSStatusBarStyler (val), View (val), Style (val), u44 (val)
    -- upvalues: AccountUpgradePageView (val)
    -- types: a1: table
    local onComplete = a1.onComplete
    local v1 = {onComplete}
    local v2 = React.useCallback(
        function(a1) -- Line: 49; upvalues: onComplete (val)
            if a1.isSuccess then
                onComplete(a1)
            end
        end,
        v1
    )
    local onUnrecoverableFailure = a1.onUnrecoverableFailure
    local v3 = {onUnrecoverableFailure}
    local v4 = useAccountUpgradeViewModel({
        flow = a1.flow,
        surface = AccountUpgradeSurface.FullPage,
        currentUsername = a1.currentUsername,
        onSignUpComplete = v2,
        onSignUpFailed = React.useCallback(
            function(a1)
                -- Line: 56
                -- upvalues: onUnrecoverableFailure (val), isAccountUpgradeErrorUnrecoverable (upval)
                -- types: a1: number?
                if onUnrecoverableFailure and isAccountUpgradeErrorUnrecoverable(a1) then
                    onUnrecoverableFailure()
                end
            end,
            v3
        ),
        onSignOut = a1.onSignOut,
        onLegalLinkSelected = a1.onLegalLinkSelected,
    })

    useIOSStatusBarStyler(true)

    return React.createElement(
        View,
        {tag = "size-full", testId = "AccountUpgradePageTheme"},
        {
            Theme = React.createElement(
                Style.UiModeStyleProvider,
                {style = u44},
                {Page = React.createElement(AccountUpgradePageView, v4)}
            ),
        }
    )
end