-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.ScrollSection.ScrollSection
-- Decompile time: 4.49 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Divider = Foundation.Divider
local ScrollView = Foundation.ScrollView
local Visibility = Foundation.Enums.Visibility
local u17 = {
    ScrollingDirection = Enum.ScrollingDirection.Y,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}
u17.CanvasSize = UDim2.fromScale(0, 0)
u17.scrollBarVisibility = Visibility.Auto

local function renderScrollView(a1)
    -- Line: 40
    -- upvalues: React (val), ScrollView (val), u17 (val), View (val)
    -- types: a1: table
    return React.createElement(
        ScrollView,
        {
            tag = "grow size-full-0",
            LayoutOrder = a1.scrollLayoutOrder,
            scroll = u17,
            selection = {Selectable = false},
            onAbsoluteCanvasSizeChanged = a1.onAbsoluteCanvasSizeChanged,
            onAbsoluteWindowSizeChanged = a1.onAbsoluteWindowSizeChanged,
        },
        {
            Content = React.createElement(
                View,
                {tag = "col size-full-0 auto-y padding-bottom-xlarge"},
                a1.contentChildren
            ),
        }
    )
end

local function hasVerticalScrollOverflow(a1) -- Line: 55; types: a1: userdata
    local Y = a1.AbsoluteCanvasSize.Y
    return a1.AbsoluteWindowSize.Y + 1 < Y
end

return function(a1)
    -- Line: 59
    -- upvalues: React (val), Divider (val), View (val), renderScrollView (val)
    -- types: a1: table
    local v1
    local pinHeader = a1.pinHeader
    local useInternalScroll = a1.useInternalScroll
    local children = a1.children
    local v2, u8 = React.useState(false)
    local u13 = React.useCallback(
        function(a1) -- Line: 66; upvalues: u8 (val); types: a1: userdata
            local Y = a1.AbsoluteCanvasSize.Y
            u8(a1.AbsoluteWindowSize.Y + 1 < Y)
        end,
        {}
    )
    local v3 = {u13}
    local v4 = React.useCallback(
        function(a1) -- Line: 70; upvalues: u13 (val); types: a1: userdata
            u13(a1)
        end,
        v3
    )
    local v5 = {u13}
    local v6 = React.useCallback(
        function(a1) -- Line: 74; upvalues: u13 (val); types: a1: userdata
            u13(a1)
        end,
        v5
    )
    v3 = if not v2 then
        nil
    else
        React.createElement(
            Divider,
            {LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 1)}
        )
    v5 = if not a1.header then
        nil
    else
        React.createElement(
            View,
            {tag = "auto-xy", LayoutOrder = 1},
            a1.header
        )
    local v7 = {onAbsoluteCanvasSizeChanged = v4, onAbsoluteWindowSizeChanged = v6}
    local v8 = pinHeader and v5 ~= nil

    if not useInternalScroll then
        local v9 = {}
        local createElement_2 = React.createElement
        local v10 = {Header = if v8 then nil else if not v5 then nil else v5}
        v10.Body = if not children then
            nil
        else
            React.createElement(React.Fragment, nil, children)
        v9.StaticContent = createElement_2(
            View,
            {
                tag = "col size-full-0 auto-y padding-bottom-xlarge",
                LayoutOrder = if not v8 then 1 else 2,
            },
            v10
        )
        v1 = v9
    else
        v1 = if not v8 then
            {
                ScrollContent = renderScrollView({
                    scrollLayoutOrder = 1,
                    contentChildren = {
                        Header = v5,
                        Body = if not children then
                            nil
                        else
                            React.createElement(React.Fragment, nil, children),
                    },
                    onAbsoluteCanvasSizeChanged = v7.onAbsoluteCanvasSizeChanged,
                    onAbsoluteWindowSizeChanged = v7.onAbsoluteWindowSizeChanged,
                }),
            }
        else
            {
                Header = v5,
                ScrollContent = renderScrollView({
                    scrollLayoutOrder = 2,
                    contentChildren = children or {},
                    onAbsoluteCanvasSizeChanged = v7.onAbsoluteCanvasSizeChanged,
                    onAbsoluteWindowSizeChanged = v7.onAbsoluteWindowSizeChanged,
                }),
            }
    end

    return React.createElement(
        View,
        {
            tag = {
                ["col size-full-0 padding-top-xlarge"] = true,
                grow = useInternalScroll,
                ["auto-y"] = not useInternalScroll,
            },
            LayoutOrder = a1.layoutOrder,
        },
        {
            Inner = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = {
                        ["col gap-small size-full-0"] = true,
                        grow = useInternalScroll,
                        ["auto-y"] = not useInternalScroll,
                    },
                },
                if useInternalScroll or not v8 then
                    v1
                else
                    {Header = v5, StaticContent = v1.StaticContent}
            ),
            ScrollAffordanceDivider = if not useInternalScroll then nil else v3,
        }
    )
end