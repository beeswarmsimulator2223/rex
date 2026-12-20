-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style
-- Decompile time: 7.41 ms

local Parent = script.Parent
local UIBlox = require(Parent.UIBlox)
local StyleProviderWithDefaultTheme = require(script.StyleProviderWithDefaultTheme)
local FFlagAppNavBarPerItemThemeOverride = (require(Parent.SharedFlags)).FFlagAppNavBarPerItemThemeOverride
local DesignTokens = require(script.DesignTokens)
local UiModeStyleProvider = require(script.UiModeStyleProvider)
local AppFoundationThemeName = require(script.AppFoundationThemeName)
local FFlagAppClassicThemeGreenButtonColors = require(script.FFlagAppClassicThemeGreenButtonColors)
local getClassicThemeTokenOverrides = require(script.getClassicThemeTokenOverrides)

return {
    AppStyleProvider = UIBlox.App.Style.AppStyleProvider,
    Colors = require(script.Colors),
    Constants = UIBlox.App.Style.Constants,
    Themes = {
        DarkTheme = UIBlox.App.Style.Themes.DarkTheme,
        LightTheme = UIBlox.App.Style.Themes.LightTheme,
    },
    DesignTokenProvider = DesignTokens.DesignTokenProvider,
    UiModeStyleProvider = UiModeStyleProvider,
    useDesignTokens = DesignTokens.useDesignTokens,
    mapTypographyVariantToFontEnum = DesignTokens.mapTypographyVariantToFontEnum,
    GetTextSize = require(script.Utils.GetTextSize),
    StyleProviderWithDefaultTheme = StyleProviderWithDefaultTheme,
    AppFoundationThemeName = AppFoundationThemeName,
    FFlagAppClassicThemeGreenButtonColors = FFlagAppClassicThemeGreenButtonColors,
    getClassicThemeTokenOverrides = getClassicThemeTokenOverrides,
    AppFonts = require(script.AppFonts),
    AppearanceContext = require(script.AppearanceContext),
    UiModeBrandThemeContext = if not FFlagAppNavBarPerItemThemeOverride then nil else require(script.UiModeBrandThemeContext),
    getSceneOverridesStore = require(script.getSceneOverridesStore),
    ["jest.config"] = script["jest.config"],
}