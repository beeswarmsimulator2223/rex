-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.Content.DialogContent
-- Decompile time: 2.70 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ScrollView = require(Foundation.Components.ScrollView)

require(Foundation.Components.Types)

local Visibility = require(Foundation.Enums.Visibility)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local useScrollBarPadding = require(script.Parent.useScrollBarPadding)
local useDialogVariants = require(script.Parent.Parent.useDialogVariants).useDialogVariants
local useDialog = require(script.Parent.Parent.useDialog)

return function(a1)
    -- Line: 20
    -- upvalues: useScrollBarPadding (val), useDialogVariants (val), useDialog (val), React (val), ScrollView (val)
    -- upvalues: withCommonProps (val), Visibility (val)
    local v1, v2, v3 = useScrollBarPadding()
    local v4 = useDialogVariants()
    a1.testId = ("%*--content"):format((useDialog()).testId)
    local Selectable = if a1.Selectable ~= nil then a1.Selectable else true
    local createElement = React.createElement
    local v5 = {}
    local v6 = {
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, 0),
    }
    local Auto = if not v1 then Visibility.None else Visibility.Auto
    v6.scrollBarVisibility = Auto
    v5.scroll = v6
    v5.layout = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalFlex = Enum.UIFlexAlignment.Fill,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v5.selection = {
        Selectable = Selectable and v1,
        NextSelectionUp = a1.NextSelectionUp,
        NextSelectionDown = a1.NextSelectionDown,
        NextSelectionLeft = a1.NextSelectionLeft,
        NextSelectionRight = a1.NextSelectionRight,
    }
    v5.onAbsoluteCanvasSizeChanged = v3
    v5.onAbsoluteWindowSizeChanged = v3
    v5.tag = v4.content.tag

    return createElement(
        ScrollView,
        withCommonProps(a1, v5),
        {
            ScrollPadding = React.createElement(
                "UIPadding",
                {
                    PaddingRight = v2:map(function(a1) -- Line: 57; types: a1: number
                        return UDim.new(0, a1)
                    end),
                }
            ),
            ScrollContent = React.createElement(React.Fragment, nil, a1.children),
        }
    )
end