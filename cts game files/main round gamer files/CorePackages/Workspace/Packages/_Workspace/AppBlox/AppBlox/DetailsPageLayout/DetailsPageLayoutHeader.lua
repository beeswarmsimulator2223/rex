-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPageLayout.DetailsPageLayoutHeader
-- Decompile time: 13.86 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local View = Foundation.View
local IconButton = Foundation.IconButton
local useTokens = Foundation.Hooks.useTokens
local useDeviceInsets = Responsive.useDeviceInsets
local DetailsPageLayoutContext = require(script.Parent.DetailsPageLayoutContext)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 45
        -- upvalues: useTokens (val), useDeviceInsets (val), React (val), DetailsPageLayoutContext (val)
        -- upvalues: Foundation (val), Responsive (val), IconButton (val), View (val)
        -- types: a1: table
        local v1, v2, v3, v4, v5
        local u3 = useTokens()
        local v6 = useDeviceInsets()
        local v7 = React.useContext(DetailsPageLayoutContext)
        local setHasHeader = v7.setHasHeader
        local v8 = {setHasHeader}

        React.useEffect(
            function() -- Line: 51; upvalues: setHasHeader (val)
                setHasHeader(true)
                return function() -- Line: 53; upvalues: setHasHeader (upval)
                    setHasHeader(false)
                end
            end,
            v8
        )

        local hasFullBleed = v7.hasFullBleed
        local headerBarHeight = v7.headerBarHeight
        local stickyHeaderActive = v7.stickyHeaderActive
        local headerOpacity = v7.headerOpacity
        local top = v6.top
        local onClose = v7.onClose
        local isFullscreenOverlay = v7.isFullscreenOverlay
        local onExitFullscreenOverlay = v7.onExitFullscreenOverlay
        local closeIconName = a1.closeIconName or Foundation.Enums.IconName.ChevronLargeLeft
        local backgroundColor = a1.backgroundColor

        if not backgroundColor then
            backgroundColor = u3.Color.Surface.Surface_0
        end

        local v9 = Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small)
        local testId = v7.testId

        assert(testId, "DetailsPageLayout.Header must be used within DetailsPageLayout.Root")

        local v10 = if not isFullscreenOverlay then
            onClose
        else
            if not onExitFullscreenOverlay then onClose else onExitFullscreenOverlay
        local ChevronLargeLeft = if not isFullscreenOverlay then
            closeIconName
        else
            Foundation.Enums.IconName.ChevronLargeLeft
        local v11 = if not isFullscreenOverlay then headerOpacity else nil
        local v12 = if not hasFullBleed then
            nil
        else
            if not v11 then
                nil
            else
                v11:map(function(a1) -- Line: 85; types: a1: number
                    return a1 >= 0.5
                end)
        local children = a1.children
            and (hasFullBleed and v11 or not hasFullBleed or stickyHeaderActive)

        if not v10 then
            v1 = nil
        else
            local createElement = React.createElement
            local v13 = {variant = Foundation.Enums.ButtonVariant.Utility}
            local Medium = if not v9 then
                Foundation.Enums.InputSize.Large
            else
                Foundation.Enums.InputSize.Medium
            v13.size = Medium
            v13.icon = ChevronLargeLeft
            v13.onActivated = v10
            v13.testId = if not testId then nil else ("%*--close-button"):format(testId)
            v1 = createElement(IconButton, v13)
        end

        if not a1.fullWidthContent then
            local createElement_5 = React.createElement
            v3 = {
                LayoutOrder = 1,
                tag = {
                    ["row align-y-center fill size-full-0 auto-y padding-x-medium"] = v9,
                    ["row align-y-center fill size-full-0 auto-y padding-x-xlarge"] = not v9,
                },
            }
            v3.padding = if not (top > 0) then nil else {top = UDim.new(0, top)}
            v4 = {}

            if not v1 then
                v5 = nil
            else
                v5 = React.createElement(
                    View,
                    {
                        tag = {
                            ["auto-xy radius-medium"] = a1.backgroundColor ~= nil,
                            ["auto-xy radius-medium bg-over-media-0"] = a1.backgroundColor == nil,
                        },
                        backgroundStyle = if not a1.backgroundColor then
                            nil
                        else
                            {
                                Color3 = backgroundColor.Color3,
                                Transparency = backgroundColor.Transparency,
                            },
                    },
                    {CloseButton = v1}
                )
            end

            v4.Container = v5
            v4.Children = if not children then
                nil
            else
                React.createElement(
                    View,
                    {tag = "fill auto-y", LayoutOrder = 1, Visible = v12},
                    {
                        Content = React.createElement(React.Fragment, nil, a1.children),
                    }
                )
            v2 = createElement_5(View, v3, v4)
        else
            local createElement_2 = React.createElement
            v4 = {}

            if not v1 then
                v5 = nil
            else
                v5 = React.createElement(
                    View,
                    {
                        ZIndex = 2,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, if not v9 then u3.Padding.XLarge else u3.Padding.Medium, 0.5, (math.floor(top / 2))),
                        tag = {
                            ["auto-xy radius-medium"] = a1.backgroundColor ~= nil,
                            ["auto-xy radius-medium bg-over-media-0"] = a1.backgroundColor == nil,
                        },
                        backgroundStyle = if not a1.backgroundColor then
                            nil
                        else
                            {
                                Color3 = backgroundColor.Color3,
                                Transparency = backgroundColor.Transparency,
                            },
                    },
                    {CloseButton = v1}
                )
            end

            v4.CloseButtonOverlay = v5
            v4.Children = if not children then
                nil
            else
                React.createElement(
                    View,
                    {
                        Size = UDim2.new(1, 0, 1, -top),
                        Position = UDim2.new(0, 0, 0, top),
                        Visible = v12,
                    },
                    {
                        Content = React.createElement(React.Fragment, nil, a1.children),
                    }
                )
            v2 = createElement_2(
                View,
                {LayoutOrder = 1, tag = "fill size-full-0"},
                v4
            )
        end

        local createElement_8 = React.createElement
        v3 = {ZIndex = 2, tag = "col"}
        v3.Size = UDim2.new(1, 0, 0, headerBarHeight)
        v3.backgroundStyle = if not hasFullBleed then
            {Color3 = backgroundColor.Color3, Transparency = backgroundColor.Transparency}
        else
            if v11 then
                v11:map(function(a1) -- Line: 179; upvalues: backgroundColor (val); types: a1: number
                    return {
                        Color3 = backgroundColor.Color3,
                        Transparency = math.lerp(1, backgroundColor.Transparency, a1),
                    }
                end)
            else
                {
                    Color3 = backgroundColor.Color3,
                    Transparency = backgroundColor.Transparency,
                }
        v3.ref = a2

        return createElement_8(
            View,
            v3,
            {
                HeaderContent = v2,
                BottomBorder = React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        backgroundStyle = if not v11 then
                            {
                                Color3 = u3.Color.Stroke.Muted.Color3,
                                Transparency = u3.Color.Stroke.Muted.Transparency,
                            }
                        else
                            v11:map(function(a1) -- Line: 191; upvalues: u3 (val); types: a1: number
                                return {
                                    Color3 = u3.Color.Stroke.Muted.Color3,
                                    Transparency = math.lerp(1, u3.Color.Stroke.Muted.Transparency, a1),
                                }
                            end),
                        testId = if not testId then nil else ("%*--header--bottom-border"):format(testId),
                        Size = UDim2.new(1, 0, 0, u3.Stroke.Standard),
                    }
                ),
            }
        )
    end)
)