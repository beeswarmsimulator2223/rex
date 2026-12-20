-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppNavigation.RobloxAppNavigation
-- Decompile time: 1.76 ms

local NavigationCommands = require(script.NavigationCommands)
local AppNavigationRegistry = require(script.AppNavigationRegistry)
local Parent = script.Parent
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local FFlagSignalsNavP3hMisc = (require(Parent.SharedFlags)).FFlagSignalsNavP3hMisc

return {
    AppNavigationRegistry = AppNavigationRegistry,
    isNavigationAvailable = AppNavigationRegistry.isRegistered,
    NavigationCommands = NavigationCommands,
    useNavigationProps = require(script.useNavigationProps),
    withNavigationProps = require(script.withNavigationProps),
    withNavigationFocusIgnoringNavigation = if not FFlagSignalsNavP3hMisc then nil else require(script.withNavigationFocusIgnoringNavigation),
    CurrentTabContext = require(script.CurrentTabContext),
    TopBarContext = require(script.TopBarContext),
    resolveNavigationTarget = require(script.resolveNavigationTarget),
    useIsRouteOnScreen = if not FFlagEnableOnScreenAPIIntegration then nil else require(script.useIsRouteOnScreen),
    OnScreenContext = if not FFlagEnableOnScreenAPIIntegration then nil else require(script.OnScreenContext),
    useOnScreenNavigationListener = if not FFlagEnableOnScreenAPIIntegration then nil else require(script.useOnScreenNavigationListener),
    ["jest.config"] = script["jest.config"],
}