-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPillMenu.OverflowMenuPageShell
-- Decompile time: 6.30 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagBuildAdsUiPolish = require(BuildExperience.Flags.FFlagBuildAdsUiPolish)
local useScrollPerformanceTracker = require(BuildExperience.Telemetry.useScrollPerformanceTracker)
local IconButton = Foundation.IconButton
local Divider = Foundation.Divider
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 35
    -- upvalues: React (val), useScrollPerformanceTracker (val), View (val), IconButton (val), IconName (val)
    -- upvalues: InputSize (val), ButtonVariant (val), Text (val), ScrollView (val), Divider (val)
    -- upvalues: FFlagBuildAdsUiPolish (val)
    -- types: a1: table
    local v1 = a1.testId or "overflow-menu-page"
    local v2 = React.useRef(nil)

    useScrollPerformanceTracker(a1.scrollPerformanceIntervalName or "BuildOverflowMenuPageShell", v2)

    local v3 = React.createElement(
        View,
        {
            tag = {
                ["composition-content-body"] = true,
                ["col size-full"] = a1.disableScrolling == true,
                ["col size-full-0 auto-y"] = a1.disableScrolling ~= true,
            },
            testId = ("%*-content-body"):format(v1),
        },
        {Content = a1.content}
    )
    local createElement_2 = React.createElement
    local v4 = {LayoutOrder = a1.layoutOrder}
    v4.tag = {["composition-layout-detail"] = true, ["col align-x-center size-full bg-surface-0"] = true}
    v4.testId = v1
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {
        LayoutOrder = 1,
        tag = {
            ["composition-content-header"] = true,
            ["row align-y-center gap-small size-full-0 auto-y padding-y-small"] = true,
        },
        testId = ("%*-header"):format(v1),
    }
    local v7 = {}
    local createElement_4 = React.createElement
    local v8 = {LayoutOrder = 1, isCircular = true}
    local closeIcon = a1.closeIcon or IconName.ChevronLargeLeft
    v8.icon = closeIcon
    v8.isDisabled = a1.isCloseDisabled
    v8.onActivated = a1.onClose
    v8.size = InputSize.Large
    v8.testId = ("%*-close"):format(v1)
    v8.variant = ButtonVariant.Utility
    v7.Close = createElement_4(IconButton, v8)
    local v9 = if a1.headerContent == nil then
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "fill text-heading-medium text-align-x-left text-truncate-end content-emphasis",
                Text = a1.title,
            }
        )
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "grow auto-y", testId = ("%*-header-content"):format(v1)},
            {Content = a1.headerContent}
        )
    v7.Title = v9
    v7.Trailing = if a1.headerTrailing == nil then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 3, tag = "auto-xy", testId = ("%*-header-trailing"):format(v1)},
            {Content = a1.headerTrailing}
        )
    v5.Header = createElement_3(View, v6, v7)
    local v10 = if not a1.disableScrolling then
        React.createElement(
            ScrollView,
            {
                LayoutOrder = 2,
                tag = "fill size-full-0 bg-surface-0",
                scrollingFrameRef = v2,
                testId = ("%*-scroll-view"):format(v1),
                scroll = {
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(1, 0, 0, 0),
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                },
            },
            {ContentBody = v3}
        )
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "fill size-full-0 bg-surface-0", testId = ("%*-body"):format(v1)},
            {ContentBody = v3}
        )
    v5.Body = v10
    v5.FooterDivider = if a1.footer == nil or a1.footerDivider == false then
        nil
    else
        React.createElement(
            Divider,
            {LayoutOrder = 3, testId = ("%*-footer-divider"):format(v1)}
        )
    v5.Footer = if a1.footer == nil then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 4,
                ZIndex = if not FFlagBuildAdsUiPolish then nil else 2,
                tag = {["composition-content-body"] = true, ["size-full-0 auto-y"] = true},
                testId = ("%*-footer-body"):format(v1),
            },
            {Footer = a1.footer}
        )

    return createElement_2(View, v4, v5)
end