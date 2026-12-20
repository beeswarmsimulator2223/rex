-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.LayoutSlots
-- Decompile time: 8.01 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local SlideTransitionContext = require(GenericAbuseReporting.BeduiV2.Components.SlideTransitionContext)
local Subtitle = require(GenericAbuseReporting.BeduiV2.Components.Subtitle)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local Sheet = Foundation.Sheet
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local useIsSlideAnimating = SlideTransitionContext.useIsSlideAnimating
local u47 = React.createContext(false)
local v1 = React.forwardRef(function(a1, a2)
    -- Line: 70
    -- upvalues: React (val), TextWithTranslation (val)
    -- types: a1: table
    return React.createElement(
        TextWithTranslation,
        {
            tag = "size-full-0 auto-y text-heading-medium",
            input = a1.input,
            layoutOrder = a1.layoutOrder,
        }
    )
end)
local v2 = React.forwardRef(function(a1, a2)
    -- Line: 78
    -- upvalues: React (val), View (val), TextWithTranslation (val), Subtitle (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {tag = "col gap-xsmall size-full-0 auto-y", LayoutOrder = a1.layoutOrder}
    local v2 = {
        Title = React.createElement(
            TextWithTranslation,
            {
                tag = "size-full-0 auto-y text-title-large",
                input = a1.input,
                layoutOrder = a1.layoutOrder,
            }
        ),
    }
    local subtitle = a1.subtitle
        and React.createElement(
            Subtitle,
            {
                subtitle = a1.subtitle,
                layoutOrder = if not a1.layoutOrder then 2 else a1.layoutOrder + 1,
            }
        )
    v2.Subtitle = subtitle

    return createElement(View, v1, v2)
end)
local v3 = {
    Title = v1,
    Layout = React.forwardRef(function(a1, a2) -- Line: 100; upvalues: React (val), Sheet (val); types: a1: table
        return React.createElement(
            React.Fragment,
            nil,
            {
                Content = React.createElement(
                    Sheet.Content,
                    {ref = a2, isContentFullBleed = a1.isContentFullBleed},
                    a1.body
                ),
                Actions = if a1.actions == nil then
                    nil
                else
                    React.createElement(Sheet.Actions, nil, a1.actions),
            }
        )
    end),
    ContentInset = React.forwardRef(function(a1, a2) -- Line: 116; upvalues: React (val), View (val); types: a1: table
        return React.createElement(
            View,
            {
                tag = "col gap-medium size-full-0 auto-y padding-x-xlarge",
                LayoutOrder = a1.layoutOrder,
            },
            a1.children
        )
    end),
}
local v4 = React.forwardRef(function(a1, a2)
    -- Line: 145
    -- upvalues: React (val), u47 (val), useTokens (val), useIsSlideAnimating (val), View (val)
    -- types: a1: table
    local v1 = React.useContext(u47)
    local v2 = useTokens()
    local v3 = useIsSlideAnimating():map(function(a1) -- Line: 149; types: a1: boolean
        if a1 then
            return 1
        end

        return 0
    end)
    local createElement = React.createElement
    local v4 = {}
    local createElement_2 = React.createElement
    local createElement_3 = React.createElement
    local v5 = {
        ZIndex = 2,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Selectable = false,
        ScrollBarThickness = 1,
        Size = UDim2.new(1, 0, 1, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(1, 0, 0, 0),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarImageTransparency = v3,
    }
    local createElement_4 = React.createElement
    local createElement_5 = React.createElement
    local v6 = {
        Size = if not v1 then nil else UDim2.new(0, 468 * v2.Config.UI.Scale, 0, 0),
        tag = {["col gap-medium auto-y"] = true, ["size-full-0"] = not v1},
    }
    local v7 = {Body = a1.body}
    v7.LandscapeActions = if not v1 or a1.actions == nil then
        nil
    else
        React.createElement(
            View,
            {tag = "auto-xy padding-bottom-small padding-top-small", LayoutOrder = 1000},
            a1.actions
        )
    v4.BodyWrapper = createElement_2(
        View,
        {tag = "fill size-full-0", LayoutOrder = 1},
        createElement_3(
            "ScrollingFrame",
            v5,
            createElement_4(
                View,
                {
                    tag = {
                        ["align-x-center size-full-0 auto-y margin-bottom-medium"] = true,
                        ["padding-top-large"] = v1,
                    },
                },
                createElement_5(View, v6, v7)
            )
        )
    )
    v4.PortraitActionsWrapper = if v1 or a1.actions == nil then
        nil
    else
        React.createElement(
            View,
            {tag = "align-x-center size-full-0 auto-y padding-bottom-small", LayoutOrder = 2},
            React.createElement(
                View,
                {tag = "row gap-medium position-bottom-center size-full-0 auto-y", ZIndex = 2},
                a1.actions
            )
        )

    return createElement(
        View,
        {tag = "col size-full", ref = a2},
        v4
    )
end)
local v5 = React.forwardRef(function(a1, a2) -- Line: 225; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        a1.children
    )
end)
local u72 = React.createContext(v3)

return {
    INLINE_LANDSCAPE_WIDTH = 468,
    sheetSlots = v3,
    inlineSlots = {Title = v2, Layout = v4, ContentInset = v5},
    LayoutSlotsProvider = function(a1) -- Line: 245; upvalues: React (val), u72 (val); types: a1: table
        return React.createElement(
            u72.Provider,
            {value = a1.slots},
            a1.children
        )
    end,
    useLayoutSlots = function() -- Line: 256; upvalues: React (val), u72 (val)
        return React.useContext(u72)
    end,
    OverlaidControlsProvider = function(a1) -- Line: 58; upvalues: React (val), u47 (val); types: a1: table
        return React.createElement(
            u47.Provider,
            {value = a1.value},
            a1.children
        )
    end,
    useShouldUseOverlaidControls = function() -- Line: 65; upvalues: React (val), u47 (val)
        return React.useContext(u47)
    end,
}