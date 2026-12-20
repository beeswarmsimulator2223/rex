-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppHeaderBar.AppHeaderBar
-- Decompile time: 0.97 ms

local Parent = script.Parent
local FFlagEnableClassicThemeHeaderBackground = require(Parent.SharedFlags).FFlagEnableClassicThemeHeaderBackground

return {
    AppHeaderBar = require(script.Components.AppHeaderBarResponsive),
    AppHeaderBarClassicThemeBackground = if not FFlagEnableClassicThemeHeaderBackground then
        nil
    else
        require(script.Components.AppHeaderBarClassicThemeBackground),
    useClassicThemeHeaderBackgroundConfig = if not FFlagEnableClassicThemeHeaderBackground then
        nil
    else
        require(script.Hooks.useClassicThemeHeaderBackgroundConfig),
    makeBackButton = require(script.Utils).makeBackButton,
    makeCloseButton = require(script.Utils).makeCloseButton,
    ["jest.config"] = script["jest.config"],
}