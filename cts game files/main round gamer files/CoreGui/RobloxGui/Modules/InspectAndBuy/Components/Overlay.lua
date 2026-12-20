-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.Overlay
-- Decompile time: 3.67 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local useSelector = require(CorePackages.Workspace.Packages.RoactUtils).Hooks.RoactRodux.useSelector
local useStyle = require(CorePackages.Packages.UIBlox).Core.Style.useStyle
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local u32 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local Provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local Parent = script.Parent.Parent
local Colors = require(Parent.Colors)
local OverlayComponents = require(Parent.Components.OverlayComponents)

local function selectOverlayComponent(a1) -- Line: 31; upvalues: OverlayComponents (val)
    return OverlayComponents[a1.overlay.overlay]
end

local function selectOverlayProps(a1) -- Line: 35
    return a1.overlay.overlayProps
end

return function(a1)
    -- Line: 39
    -- upvalues: useSelector (val), selectOverlayComponent (val), selectOverlayProps (val), useStyle (val), React (val)
    -- upvalues: ReactFocusNavigation (val), u32 (val), Provider (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), Colors (val)
    local v1 = useSelector(selectOverlayComponent)
    local v2 = useSelector(selectOverlayProps)
    local v3 = useStyle()
    local createElement = React.createElement
    local Provider_2 = ReactFocusNavigation.FocusNavigationContext.Provider
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {
        isIsolated = true,
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
    }
    local v7 = {}
    local createElement_4 = React.createElement
    local v8 = {
        BorderSizePixel = 0,
        BackgroundTransparency = v3.Tokens.Color.Common.Scrim.Transparency,
        BackgroundColor3 = Colors.Black,
        Size = UDim2.fromScale(1, 1),
    }
    v8.Visible = v1 ~= nil
    v7.OverlayContainer = createElement_4(
        "Frame",
        v8,
        {Overlay = v1 and React.createElement(v1, v2) or nil}
    )
    v5.FocusNavigationCoreScriptsWrapper = createElement_3(FocusRoot, v6, v7)
    v4.FocusNavigationRegistryProvider = createElement_2(Provider, nil, v5)

    return createElement(
        Provider_2,
        {value = u32},
        v4
    )
end