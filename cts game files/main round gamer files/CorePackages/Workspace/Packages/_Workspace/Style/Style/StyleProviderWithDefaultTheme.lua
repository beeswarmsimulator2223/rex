-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.StyleProviderWithDefaultTheme
-- Decompile time: 2.39 ms

local Style = script:FindFirstAncestor("Style")
local Parent = Style.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Constants = UIBlox.App.Style.Constants
local UiModeStyleProvider = require(Style.UiModeStyleProvider)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local useTokens = Foundation.Hooks.useTokens
local u32 = {withUiModeSupport = true, withDarkTheme = true}

return function(a1)
    -- Line: 35
    -- upvalues: Cryo (val), u32 (val), useTokens (val), React (val), UiModeStyleProvider (val), AppStyleProvider (val)
    -- upvalues: ColorMode (val), Constants (val), FoundationProvider (val)
    local v1 = Cryo.Dictionary.join(u32, a1)
    local v2 = useTokens().Config ~= nil
    local createElement = React.createElement
    local v3 = if not a1.withUiModeSupport then AppStyleProvider else UiModeStyleProvider
    local v4 = {}
    local v5 = {}
    local Dark = if not v1.withDarkTheme then ColorMode.Light else ColorMode.Dark
    v5.themeName = Dark
    v5.fontName = Constants.FontName.Gotham
    v4.style = v5
    local v6 = createElement(v3, v4, v1.children)

    if not a1.withUiModeSupport and not v2 then
        local createElement_2 = React.createElement
        v5 = {}
        local Dark_2 = if not v1.withDarkTheme then ColorMode.Light else ColorMode.Dark
        v5.colorMode = Dark_2

        return createElement_2(FoundationProvider, v5, v6)
    end

    return v6
end