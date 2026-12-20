-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Overlay.OverlayProvider
-- Decompile time: 4.21 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local getMainGui = require(Foundation.Utility.getMainGui)
local withDefaults = require(Foundation.Utility.withDefaults)
local useStyleSheet = require(Foundation.Providers.Style.StyleSheetContext).useStyleSheet

require(Foundation.Components.Types)

local OverlayContext = require(script.Parent.OverlayContext)
local ViewportBreakpointContext = require(script.Parent.ViewportBreakpointContext)
local useKeyboardAwareSize = require(script.Parent.useKeyboardAwareSize)
local useSharedViewportBreakpoint = require(script.Parent.useSharedViewportBreakpoint)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local u57 = {}
u57.DisplayOrder = Constants.MAX_LAYOUT_ORDER - 1

return function(a1)
    -- Line: 29
    -- upvalues: withDefaults (val), u57 (val), React (val), useKeyboardAwareSize (val), useStyleSheet (val)
    -- upvalues: getMainGui (val), Flags (val), useSharedViewportBreakpoint (val), OverlayContext (val)
    -- upvalues: ReactRoblox (val), ViewportBreakpointContext (val)
    local u4 = withDefaults(a1, u57)
    local v1, v2 = React.useState(u4.gui)
    local v3, u14 = React.useState(false)
    local Parent = if u4.gui then nil else v1 and v1.Parent
    local v4 = useKeyboardAwareSize(Parent)
    local v5 = useStyleSheet()
    local useCallback = React.useCallback
    local v6 = {u4.gui}
    local u32 = useCallback(
        function() -- Line: 37; upvalues: u4 (val), u14 (val)
            if u4.gui == nil then
                u14(true)
            end
        end,
        v6
    )
    local v7 = if u4.gui ~= nil then nil else if not v3 then nil else getMainGui()
    v6 = false

    if u4.gui == nil then
        v6 = false

        if v7 ~= nil then
            v6 = v3
        end
    end

    local gui = if u4.gui == nil then v1 else u4.gui
    local gui_2 = if u4.gui == nil then Parent else u4.gui
    local v8 = if not Flags.FoundationSharedViewportBreakpoint then
        nil
    else
        useSharedViewportBreakpoint(gui_2)
    local v9 = {u32, gui, gui_2}
    local v10 = React.useMemo(
        function() -- Line: 52; upvalues: u32 (val), gui (val), gui_2 (val)
            return {requestOverlay = u32, instance = gui, screen = gui_2}
        end,
        v9
    )
    local createElement = React.createElement
    local Provider = OverlayContext.Provider
    local v11 = {
        FoundationOverlay = if not v6 then
            nil
        else
            ReactRoblox.createPortal(
                React.createElement(
                    "ScreenGui",
                    {
                        Enabled = true,
                        ClipToDeviceSafeArea = false,
                        DisplayOrder = u4.DisplayOrder,
                        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                        ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
                        SafeAreaCompatibility = Enum.SafeAreaCompatibility.None,
                    },
                    {
                        SafeAreaFrame = React.createElement(
                            "Frame",
                            {BackgroundTransparency = 1, BorderSizePixel = 0, Size = v4, ref = v2}
                        ),
                        FoundationStyleLink = React.createElement(
                            "StyleLink",
                            {StyleSheet = v5}
                        ),
                    }
                ),
                v7
            ),
    }
    local v12 = if not Flags.FoundationSharedViewportBreakpoint then
        React.createElement(React.Fragment, nil, u4.children)
    else
        React.createElement(
            ViewportBreakpointContext.Provider,
            {value = v8},
            u4.children
        )
    v11.Children = v12

    return createElement(
        Provider,
        {value = v10},
        v11
    )
end