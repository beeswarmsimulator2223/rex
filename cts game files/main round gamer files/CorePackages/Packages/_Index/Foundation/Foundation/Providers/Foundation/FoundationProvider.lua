-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Foundation.FoundationProvider
-- Decompile time: 4.16 ms

local Parent_3 = script.Parent.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ContextStack = require(Parent_2.ReactUtils).ContextStack
local Flags = require(Parent.Utility.Flags)
local Cursor = require(Parent_3.Cursor)
local Overlay = require(Parent_3.Overlay)
local PanelsProvider = require(Parent_3.StudioPanels.PanelsProvider)
local PluginProvider = require(Parent_3.Plugin.PluginProvider)
local PreferencesProvider = require(Parent_3.Preferences.PreferencesProvider)

require(Parent_3.Responsive.ResponsiveContext)

local ResponsiveProvider = require(Parent_3.Responsive.ResponsiveProvider)
local StyleProvider = require(Parent_3.Style.StyleProvider)

require(Parent.Components.Types)

local WidgetsProvider = require(Parent_3.StudioWidgets.WidgetsProvider)
local ElevationProvider = require(Parent_3.Elevation.ElevationProvider).ElevationProvider
local ScreenRegionProvider = require(Parent_3.ScreenRegion.ScreenRegionProvider).ScreenRegionProvider
local isPluginElevated = require(Parent_3.Plugin.isPluginElevated)
local u70 = table.freeze({})

return function(a1)
    -- Line: 38
    -- upvalues: Flags (val), u70 (val), React (val), PluginProvider (val), ElevationProvider (val)
    -- upvalues: PreferencesProvider (val), StyleProvider (val), ResponsiveProvider (val), Overlay (val), Cursor (val)
    -- upvalues: ScreenRegionProvider (val), isPluginElevated (val), WidgetsProvider (val), PanelsProvider (val)
    -- upvalues: ContextStack (val)
    local preferences = if not a1.preferences then
        if not Flags.FoundationProviderStableEmptyTable then {} else u70
    else
        a1.preferences
    local responsiveConfig = if not a1.responsiveConfig then
        if not Flags.FoundationProviderStableEmptyTable then {} else u70
    else
        a1.responsiveConfig
    local v1 = {}
    local v2 = React.createElement(
        PluginProvider,
        {plugin = a1.plugin}
    )
    local v3 = React.createElement(ElevationProvider, nil)
    local v4 = React.createElement(PreferencesProvider, preferences)
    local v5 = React.createElement(
        StyleProvider,
        {
            themeName = a1.themeName,
            colorMode = a1.colorMode,
            theme = a1.theme,
            device = a1.device,
            derives = a1.derives,
            scale = preferences.scale,
            tokenOverrides = a1.tokenOverrides,
        }
    )
    local v6 = React.createElement(
        ResponsiveProvider,
        {config = responsiveConfig}
    )
    local v7 = React.createElement(
        Overlay,
        if typeof(a1.overlayGui) ~= "table" then
            {gui = a1.overlayGui}
        else
            {DisplayOrder = a1.overlayGui.DisplayOrder}
    )
    v1[1] = v2
    v1[2] = v3
    v1[3] = v4
    v1[4] = v5
    v1[5] = v6
    v1[6] = v7
    v1[7] = React.createElement(Cursor)

    if Flags.FoundationScreenRegionProvider then
        table.insert(v1, (React.createElement(ScreenRegionProvider, nil)))
    end

    if a1.plugin and isPluginElevated(a1.plugin) then
        table.insert(
            v1,
            (React.createElement(
                WidgetsProvider,
                {}
            ))
        )

        table.insert(
            v1,
            (React.createElement(
                PanelsProvider,
                {}
            ))
        )
    end

    return React.createElement(
        ContextStack,
        {providers = v1},
        a1.children
    )
end