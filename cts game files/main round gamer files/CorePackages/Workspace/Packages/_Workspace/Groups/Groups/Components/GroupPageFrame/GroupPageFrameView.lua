-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupPageFrame.GroupPageFrameView
-- Decompile time: 7.36 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useCloseWithBackButton = require(Parent.AppBlox).useCloseWithBackButton
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local constants = require(Groups.Common.constants)
local GroupHeaderSkeleton = require(script.Parent.GroupHeaderSkeleton)
local IconName = Foundation.Enums.IconName

return React.memo(function(a1)
    -- Line: 44
    -- upvalues: React (val), useCloseWithBackButton (val), Foundation (val), IconName (val), SduiSharedUtilities (val)
    -- upvalues: AppPage (val), GroupHeaderSkeleton (val), constants (val)
    -- types: a1: table
    local onCloseActivated = a1.onCloseActivated
    local v1 = {onCloseActivated}
    local v2 = React.useCallback(
        function() -- Line: 48; upvalues: onCloseActivated (val)
            if onCloseActivated then
                onCloseActivated()
            end
        end,
        v1
    )
    local v3 = useCloseWithBackButton(nil, if not a1.includeNavigationHeaderBar then nil else v2)
    v1 = Foundation.Hooks.useTokens()
    local v4 = if not a1.showsBackButton then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                tag = "row align-y-center size-full-1400 padding-x-medium",
                ZIndex = 2,
                testId = "GroupPageFrame.BackRow",
                Position = UDim2.fromOffset(0, a1.statusBarHeight),
            },
            {
                Button = React.createElement(
                    Foundation.View,
                    {
                        tag = "row align-x-center align-y-center size-1000-1000 radius-circle",
                        testId = "GroupPageFrame.Back",
                        backgroundStyle = v1.Color.Extended.Black.Black_30,
                        stateLayer = {mode = Foundation.Enums.StateLayerMode.Dark},
                        cursor = {
                            radius = UDim.new(0, v1.Radius.Circle),
                            offset = v1.Size.Size_150,
                            borderWidth = v1.Stroke.Thicker,
                        },
                        onActivated = v2,
                    },
                    {
                        Icon = React.createElement(
                            Foundation.Icon,
                            {
                                name = IconName.ChevronLargeLeft,
                                size = Foundation.Enums.IconSize.Large,
                                style = v1.Color.Extended.White.White_100,
                            }
                        ),
                    }
                ),
            }
        )
    local createElement_4 = React.createElement
    local View_3 = Foundation.View
    local v5 = {
        testId = "GroupPageFrame",
        tag = "bg-surface-0",
        Position = UDim2.fromOffset(0, -a1.screenTopOffset),
        Size = UDim2.new(1, 0, 1, a1.screenTopOffset),
        ref = v3,
    }
    local v6 = {}
    local createElement_5 = React.createElement
    local ScrollView = Foundation.ScrollView
    local v7 = {
        tag = "size-full",
        testId = "GroupPageFrame.Scroll",
        scrollingFrameRef = a1.scrollingFrameRef,
    }
    v7.layout = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v7.scroll = {
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(1, 0, 0, 0),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollingEnabled = a1.scrollingEnabled,
        scrollBarVisibility = Foundation.Enums.Visibility.Auto,
    }
    local v8 = {
        TopOverlay = if not (0 < a1.topOverlayHeight) then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 0,
                    testId = "GroupPageFrame.TopOverlay",
                    Size = UDim2.new(1, 0, 0, a1.topOverlayHeight),
                }
            ),
    }
    v8.Header = if not a1.headerConfigKey then
        nil
    else
        React.createElement(
            SduiSharedUtilities.SduiFeatureEntryPoint,
            {
                shouldDisplayError = false,
                LayoutOrder = 1,
                appPage = AppPage.Groups,
                configKey = a1.headerConfigKey,
                identifier = a1.headerIdentifier,
                loadTimer = a1.headerLoadTimer,
                loadingSlot = React.createElement(
                    GroupHeaderSkeleton,
                    {isBelowBack = 0 < a1.topOverlayHeight}
                ),
            }
        )
    v8.Content = React.createElement(
        Foundation.View,
        {
            LayoutOrder = 2,
            tag = "size-full-0 auto-y",
            testId = "GroupPageFrame.Content",
            padding = Vector2.new(v1.Size.Size_800, 0),
            sizeConstraint = {
                MaxSize = Vector2.new(constants.COMMUNITY_CONTENT_MAX_WIDTH + 2 * v1.Size.Size_800, (1 / 0)),
            },
        },
        {
            Clip = React.createElement(
                Foundation.View,
                {tag = "size-full-0 auto-y clip", testId = "GroupPageFrame.Content.Clip"},
                a1.children
            ),
        }
    )
    v6.Scroll = createElement_5(ScrollView, v7, v8)
    v6.Back = v4
    v6.Snackbar = if not a1.snackbar then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                tag = "anchor-top-center auto-xy padding-top-large",
                ZIndex = 3,
                testId = "GroupPageFrame.Snackbar",
                Position = UDim2.new(0.5, 0, 0, a1.topOverlayHeight),
            },
            {
                Snackbar = React.createElement(
                    Foundation.Snackbar_DEPRECATED,
                    {
                        title = a1.snackbar.title,
                        icon = a1.snackbar.icon,
                        onClose = a1.onSnackbarDismissed,
                    }
                ),
            }
        )

    return createElement_4(View_3, v5, v6)
end)