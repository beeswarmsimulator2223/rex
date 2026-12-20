-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MusicPicker.MusicPicker.Components.MusicPickerTabStrip
-- Decompile time: 2.84 ms

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local Parent = MusicPicker.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local View = Foundation.View
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local useTokens = Foundation.Hooks.useTokens

require(MusicPicker.Types.MusicPickerTypes)

local function TabPill(a1)
    -- Line: 31
    -- upvalues: React (val), View (val), Foundation (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            LayoutOrder = a1.layoutOrder,
            onActivated = a1.onActivated,
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
            tag = {
                ["row align-x-center align-y-center auto-xy padding-x-medium padding-y-small radius-circle"] = true,
                ["bg-contrast"] = a1.isActive,
                ["bg-surface-300"] = not a1.isActive,
            },
        },
        {
            Label = React.createElement(
                Text,
                {
                    Text = a1.label,
                    tag = {
                        ["auto-xy text-title-medium"] = true,
                        ["content-inverse-emphasis"] = a1.isActive,
                        ["content-default"] = not a1.isActive,
                    },
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 58
    -- upvalues: useTokens (val), React (val), TabPill (val), ScrollView (val), ScrollBarVisibility (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1.tabs, v3, v4 do
        local id = j.id
        v2[id] = (React.createElement(
            TabPill,
            {
                label = j.label,
                isActive = a1.activeTabId == id,
                layoutOrder = i,
                onActivated = function() -- Line: 67; upvalues: a1 (val), id (val)
                    a1.onTabSelected(id)
                end,
            }
        ))
    end

    return React.createElement(
        ScrollView,
        {
            tag = "size-full-0 auto-y padding-y-xsmall",
            LayoutOrder = a1.LayoutOrder,
            layout = {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, v1.Gap.Small),
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
            scroll = {
                AutomaticSize = Enum.AutomaticSize.Y,
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                CanvasSize = UDim2.fromOffset(0, 0),
                ScrollingDirection = Enum.ScrollingDirection.X,
                scrollBarVisibility = ScrollBarVisibility.None,
            },
        },
        v2
    )
end