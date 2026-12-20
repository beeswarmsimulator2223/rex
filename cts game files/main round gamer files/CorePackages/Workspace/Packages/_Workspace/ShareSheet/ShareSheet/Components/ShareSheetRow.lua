-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.ShareSheetRow
-- Decompile time: 4.95 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FFlagShareSheetDesktopReadiness = require(ShareSheet.Flags.FFlagShareSheetDesktopReadiness)
local FFlagShareSheetScrollArrows = require(ShareSheet.Flags.FFlagShareSheetScrollArrows)
local ShareSheetRowWithScrollArrows = require(script.Parent.ShareSheetRowWithScrollArrows)
local ScrollView = Foundation.ScrollView
local Visibility = Foundation.Enums.Visibility
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 23
    -- upvalues: FFlagShareSheetScrollArrows (val), FFlagShareSheetDesktopReadiness (val), React (val)
    -- upvalues: ShareSheetRowWithScrollArrows (val), useTokens (val), ScrollView (val), Visibility (val)
    -- types: a1: table
    if FFlagShareSheetScrollArrows and not FFlagShareSheetDesktopReadiness then
        return React.createElement(ShareSheetRowWithScrollArrows, a1)
    end

    local v1 = useTokens()
    local margin = if not FFlagShareSheetDesktopReadiness then v1.Padding.XLarge else a1.margin

    return React.createElement(
        ScrollView,
        {
            tag = "size-full-0 auto-y",
            LayoutOrder = a1.LayoutOrder,
            padding = {left = UDim.new(0, margin), right = UDim.new(0, margin)},
            scroll = {
                AutomaticSize = Enum.AutomaticSize.Y,
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                CanvasSize = UDim2.fromScale(0, 0),
                ScrollingDirection = Enum.ScrollingDirection.X,
                ScrollingEnabled = if not FFlagShareSheetDesktopReadiness then nil else a1.isScrollingEnabled,
                scrollBarVisibility = Visibility.None,
            },
            layout = {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, if not FFlagShareSheetDesktopReadiness then v1.Padding.Medium else a1.gap),
            },
        },
        a1.children
    )
end