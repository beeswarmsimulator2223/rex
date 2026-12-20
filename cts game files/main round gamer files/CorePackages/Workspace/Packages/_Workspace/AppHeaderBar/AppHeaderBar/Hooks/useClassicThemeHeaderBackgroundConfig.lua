-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppHeaderBar.AppHeaderBar.Hooks.useClassicThemeHeaderBackgroundConfig
-- Decompile time: 5.64 ms

local u39
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Foundation = require(Parent.Foundation)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local React = require(Parent.React)
local Style = require(Parent.Style)

require(script.Parent.Parent.Components.AppHeaderBarClassicThemeBackground)

local SharedFlags = require(Parent.SharedFlags)
local FFlagAppNavBarPerItemThemeOverride = SharedFlags.FFlagAppNavBarPerItemThemeOverride
local FFlagThemeAssetsFromTokens = SharedFlags.FFlagThemeAssetsFromTokens
local FFlagClassicThemeHeaderGradientFromTokens = require(Parent_2.Flags.FFlagClassicThemeHeaderGradientFromTokens)
local UiModeBrandThemeContext = if not FFlagThemeAssetsFromTokens then
    Style.UiModeBrandThemeContext
else
    nil
local useTokens = Foundation.Hooks.useTokens

if not FFlagThemeAssetsFromTokens then
    u39 = {}
    u39.Classic_light = {
        centerImage = "rbxasset://textures/ui/LuaApp/graphic/starburst_center_classic_light.png",
        gradientColor = if not FFlagClassicThemeHeaderGradientFromTokens then Color3.fromHex("#CDECFF") else nil,
    }
    u39.Classic_dark = {
        centerImage = "rbxasset://textures/ui/LuaApp/graphic/starburst_center_classic_dark.png",
        gradientColor = if not FFlagClassicThemeHeaderGradientFromTokens then Color3.fromHex("#042349") else nil,
    }
else
    u39 = nil
end

return function()
    -- Line: 34
    -- upvalues: FFlagAppNavBarPerItemThemeOverride (val), FFlagThemeAssetsFromTokens (val), useTokens (val)
    -- upvalues: FFlagClassicThemeHeaderGradientFromTokens (val), React (val), FoundationCloudAssets (val), Style (val)
    -- upvalues: UiModeBrandThemeContext (val), u39 (val)
    if not FFlagAppNavBarPerItemThemeOverride then
        return nil
    end

    if not FFlagThemeAssetsFromTokens then
        local v1 = React.useContext(Style.AppearanceContext).theme:lower()
        return u39[("%*_%*"):format((React.useContext(UiModeBrandThemeContext)).foundationThemeName, v1)]
    end

    local v2 = useTokens()
    local CenterImage = v2.Assets.TopBar.CenterImage
    local Color3_2 = if not FFlagClassicThemeHeaderGradientFromTokens then
        v2.Color.Common.NavigationBar.Color3
    else
        nil

    return React.useMemo(
        function() -- Line: 43; upvalues: CenterImage (val), FoundationCloudAssets (upval), Color3_2 (val)
            local v1 = if not CenterImage then nil else FoundationCloudAssets.Assets[CenterImage]

            if v1 then
                return {centerImage = v1.assetId, gradientColor = Color3_2}
            end

            return nil
        end,
        {CenterImage, Color3_2}
    )
end