-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftSheetLayout.GiftSheetLayoutView
-- Decompile time: 7.89 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local IconButton = Foundation.IconButton
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local DialogSize = Foundation.Enums.DialogSize
local IconName = Foundation.Enums.IconName
local useTextSize = Foundation.Hooks.useTextSize
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset
local useTokens = Foundation.Hooks.useTokens
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

local function useFooterLayout(a1)
    -- Line: 53
    -- upvalues: useTokens (val), useTextSizeOffset (val), React (val), useTextSize (val)
    -- types: a1: string?
    local v1 = useTokens()
    local u4 = useTextSizeOffset()
    local CaptionSmall = v1.Typography.CaptionSmall
    local u10, u11 = React.useState(0)
    local v2 = React.useCallback(
        function(a1) -- Line: 59; upvalues: u11 (val); types: a1: userdata
            local u4 = math.floor(a1.AbsoluteSize.X)
            u11(function(a1) -- Line: 61; upvalues: u4 (val); types: a1: number
                if a1 == u4 then
                    return a1
                end

                return u4
            end)
        end,
        {}
    )
    local v3 = {Font = CaptionSmall.Font, FontSize = CaptionSmall.FontSize + u4}
    local u34 = useTextSize(if not (u10 > 0) then nil else a1, v3, Vector2.new(u10, (1 / 0)))
    local v4 = {a1, u10, CaptionSmall, u4, u34}
    local v5 = React.useMemo(
        function() -- Line: 72; upvalues: a1 (val), u10 (val), CaptionSmall (val), u34 (val), u4 (val)
            if a1 ~= nil and not (u10 <= 0) then
                local LineHeight = CaptionSmall.LineHeight
                local Y = if not u34 then CaptionSmall.FontSize + u4 else u34.Y

                return LineHeight * Y
            end

            return 0
        end,
        v4
    )

    return {
        topInset = v1.Padding.Medium - v1.Margin.Small,
        captionHeight = v5,
        onAbsoluteSizeChanged = if not a1 then nil else v2,
    }
end

local u39 = {}
u39[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u39[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

local function useSheetFocusRoot(a1)
    -- Line: 98
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u39 (val)
    -- types: a1: table
    local onBack = a1.onBack

    if not onBack then
        onBack = a1.onClose
    end

    return useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        eventMap = u39,
        eventHandlers = React.useMemo(
            function()
                -- Line: 100
                -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onBack (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 103; upvalues: onBack (upval)
                        a1:cancel()
                        onBack()
                    end),
                }

                return v1
            end,
            {onBack}
        ),
        isFocusable = a1.isOpen,
    })
end

return React.memo(function(a1)
    -- Line: 120
    -- upvalues: useFooterLayout (val), useSheetFocusRoot (val), React (val), Sheet (val), DialogSize (val)
    -- upvalues: IconButton (val), IconName (val), Text (val), View (val)
    -- types: a1: table
    local v1
    local v2 = true

    if a1.actions == nil then
        v2 = a1.captionText ~= nil
    end

    local v3 = useFooterLayout(a1.captionText)
    local v4 = useSheetFocusRoot(a1)
    local createElement = React.createElement
    local Root = Sheet.Root
    local v5 = {
        preferCenterSheet = true,
        testId = "GiftSheetLayoutView",
        ref = v4,
        isOpen = a1.isOpen,
        size = DialogSize.Medium,
        centerSheetHeight = a1.centerSheetHeight,
        snapPoints = a1.snapPoints,
        onClose = a1.onClose,
    }
    local v6 = {
        Header = React.createElement(
            Sheet.Header,
            {},
            {
                Back = if not a1.onBack then
                    nil
                else
                    React.createElement(
                        IconButton,
                        {
                            testId = "gift-sheet-layout-back",
                            LayoutOrder = 1,
                            icon = IconName.ChevronLargeLeft,
                            onActivated = a1.onBack,
                        }
                    ),
                Title = React.createElement(
                    Text,
                    {
                        tag = "fill auto-y text-heading-small text-align-x-left content-emphasis",
                        testId = "gift-sheet-layout-title",
                        LayoutOrder = 2,
                        Text = a1.titleText,
                    }
                ),
            }
        ),
    }
    v6.Content = React.createElement(
        Sheet.Content,
        {testId = "gift-sheet-layout-content"},
        {
            Body = React.createElement(
                View,
                {
                    tag = "col gap-medium size-full-0 auto-y padding-bottom-xsmall padding-top-xxsmall",
                    testId = "gift-sheet-layout-body",
                },
                {
                    Main = React.createElement(
                        View,
                        {
                            tag = "col size-full-0 auto-y",
                            testId = "gift-sheet-layout-main",
                            LayoutOrder = 1,
                        },
                        a1.content
                    ),
                }
            ),
        }
    )

    if not v2 then
        v1 = nil
    else
        v1 = React.createElement(
            Sheet.Actions,
            {},
            {
                Footer = React.createElement(
                    View,
                    {
                        tag = "col gap-medium size-full-0 auto-y",
                        testId = "gift-sheet-layout-footer",
                        padding = {top = UDim.new(0, v3.topInset)},
                        onAbsoluteSizeChanged = v3.onAbsoluteSizeChanged,
                    },
                    {
                        Actions = if not a1.actions then
                            nil
                        else
                            React.createElement(
                                View,
                                {tag = "col size-full-0 auto-y", LayoutOrder = 1},
                                a1.actions
                            ),
                        Caption = if not a1.captionText then
                            nil
                        else
                            React.createElement(
                                Text,
                                {
                                    tag = "text-caption-small text-wrap text-align-x-left text-align-y-top content-muted",
                                    testId = "gift-sheet-layout-caption",
                                    LayoutOrder = 2,
                                    Size = UDim2.new(1, 0, 0, v3.captionHeight),
                                    Text = a1.captionText,
                                }
                            ),
                    }
                ),
            }
        )
    end

    v6.Actions = v1

    return createElement(Root, v5, v6)
end)