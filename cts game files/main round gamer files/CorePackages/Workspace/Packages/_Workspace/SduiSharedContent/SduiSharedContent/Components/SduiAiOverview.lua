-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiAiOverview
-- Decompile time: 22.44 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.AppCommonLib)

local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Cryo = require(Parent.Cryo)
local View = Foundation.View
local Chip = Foundation.Chip
local Divider = Foundation.Divider
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local IconName = Foundation.Enums.IconName
local useAiOverviewExpansion = require(script.Parent.useAiOverviewExpansion)

return React.memo(function(a1)
    -- Line: 48
    -- upvalues: useTokens (val), usePreferences (val), useLocalization (val), React (val), Cryo (val)
    -- upvalues: useAiOverviewExpansion (val), View (val), Divider (val), Chip (val), IconName (val), ChipSize (val)
    -- upvalues: ChipVariant (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = usePreferences()
    local v4 = useLocalization({expandButtonText = "CommonUI.Controls.Action.ShowMore"})
    local useMemo = React.useMemo
    local v5 = {
        a1.index,
        a1.scrollViewPositionChangedSignal,
        a1.verticalScrollingFrameRef,
        a1.startRow,
    }
    local u16 = useMemo(
        function() -- Line: 56; upvalues: a1 (val)
            local v1 = {
                index = a1.index,
                scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
            }
            local startRow = a1.startRow or a1.index
            v1.startRow = startRow

            return v1
        end,
        v5
    )
    local v6 = {u16}
    local u22 = React.useCallback(
        function(a1) -- Line: 67; upvalues: React (upval), Cryo (upval), u16 (val)
            if a1 and typeof(a1) == "table" then
                local cloneElement, extraLocalProps, v1
                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in a1, v3, v4 do
                    extraLocalProps = j.props and j.props.extraLocalProps or {}
                    cloneElement = React.cloneElement
                    v1 = {extraLocalProps = Cryo.Dictionary.join(extraLocalProps, u16)}
                    v2[i] = (cloneElement(j, v1))
                end

                return v2
            end

            return a1
        end,
        v6
    )
    local useMemo_2 = React.useMemo
    local v7 = {a1.content, u22}
    v5 = useMemo_2(
        function() -- Line: 82; upvalues: u22 (val), a1 (val)
            return u22(a1.content)
        end,
        v7
    )
    local useMemo_3 = React.useMemo
    local v8 = {a1.footer, u22}
    v6 = useMemo_3(
        function() -- Line: 86; upvalues: u22 (val), a1 (val)
            return u22(a1.footer)
        end,
        v8
    )
    local headerGap = a1.headerGap or v2.Gap.Small
    local sectionGap = a1.sectionGap or v2.Gap.Large
    local v9 = true

    if a1.titleComponent == nil then
        v9 = a1.descriptionComponent ~= nil
    end

    local v10 = true

    if a1.content == nil then
        v10 = a1.footer ~= nil
    end

    local expandButtonText = a1.expandButtonText or v4.expandButtonText
    local backgroundStyle = a1.backgroundStyle or v2.Color.Surface.Surface_0
    local v11 = useAiOverviewExpansion({
        buttonHeight = v2.Size.Size_1000,
        compactHeight = a1.compactHeight,
        hasHeader = v9,
        hasExpandableBody = v10,
        sectionGap = sectionGap,
        reducedMotion = v3.reducedMotion,
    })
    local createElement = React.createElement
    local v12 = {
        tag = "size-full-0 auto-y",
        layout = {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, sectionGap),
        },
        backgroundStyle = a1.backgroundStyle,
        LayoutOrder = a1.layoutOrder,
    }
    v12.sizeConstraint = if not v11.shouldReserveCompactHeight then
        nil
    else
        {MinSize = Vector2.new(0, a1.compactHeight)}
    v12.testId = a1.testId or "--sdui-ai-overview"
    local v13 = {}

    if not v9 then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = 1,
                layout = {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, headerGap),
                },
                onAbsoluteSizeChanged = v11.onHeaderAbsoluteSizeChanged,
            },
            {
                Title = if not a1.titleComponent then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = "size-full-0 auto-y",
                            LayoutOrder = 1,
                            testId = "--sdui-ai-overview-title",
                        },
                        {Slot = a1.titleComponent}
                    ),
                Description = if not a1.descriptionComponent then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = "size-full-0 auto-y",
                            LayoutOrder = 2,
                            testId = "--sdui-ai-overview-description",
                        },
                        {Slot = a1.descriptionComponent}
                    ),
            }
        )
    end

    v13.Header = v1

    if not v10 then
        v1 = nil
    else
        local createElement_5 = React.createElement
        local v14 = {}
        local createElement_6 = React.createElement
        local v15 = {
            tag = {
                clip = v11.useCompactViewport,
                ["no-clip"] = not v11.useCompactViewport,
                ["auto-none"] = v11.useCompactViewport,
                ["auto-y"] = not v11.useCompactViewport,
            },
        }
        local v16 = if not v11.useCompactViewport then
            UDim2.fromScale(1, 0)
        else
            v11.animatedViewportHeight:map(function(a1) -- Line: 169; types: a1: number
                return UDim2.new(1, 0, 0, (math.ceil(a1)))
            end)
        v15.Size = v16
        v14.Inner = createElement_6(
            View,
            v15,
            {
                Content = React.createElement(
                    View,
                    {
                        tag = "size-full-0 auto-y",
                        layout = {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, sectionGap),
                        },
                        onAbsoluteSizeChanged = v11.onContentAbsoluteSizeChanged,
                    },
                    {
                        Content = if not v5 then
                            nil
                        else
                            React.createElement(
                                View,
                                {
                                    tag = "size-full-0 auto-y",
                                    LayoutOrder = 3,
                                    testId = "--sdui-ai-overview-content",
                                    layout = {
                                        FillDirection = Enum.FillDirection.Vertical,
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        Padding = UDim.new(0, sectionGap),
                                    },
                                },
                                v5
                            ),
                        Footer = if not v6 then
                            nil
                        else
                            React.createElement(
                                View,
                                {
                                    tag = "size-full-0 auto-y",
                                    LayoutOrder = 4,
                                    testId = "--sdui-ai-overview-footer",
                                    layout = {
                                        FillDirection = Enum.FillDirection.Vertical,
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        Padding = UDim.new(0, sectionGap),
                                    },
                                },
                                v6
                            ),
                    }
                ),
                FadeOverlay = if not v11.isCompact then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = "position-bottom-left anchor-bottom-left",
                            ZIndex = 2,
                            backgroundStyle = backgroundStyle,
                            Size = v11.animatedViewportHeight:map(function(a1) -- Line: 213; types: a1: number
                                return UDim2.new(1, 0, 0, (math.ceil(a1 * 0.25)))
                            end),
                        },
                        {
                            Gradient = React.createElement(
                                "UIGradient",
                                {
                                    Rotation = 90,
                                    Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        (NumberSequenceKeypoint.new(1, 0)),
                                    }),
                                }
                            ),
                        }
                    ),
            }
        )
        v1 = createElement_5(
            View,
            {tag = "col size-full-0 auto-y", LayoutOrder = 2},
            v14
        )
    end

    v13.Body = v1
    v13.ToggleButton = if not v11.isCompact then
        nil
    else
        React.createElement(
            View,
            {tag = "row align-y-center gap-xsmall size-full-0 auto-y", LayoutOrder = 3},
            {
                LeadingLine = React.createElement(
                    View,
                    {tag = "grow", LayoutOrder = 1},
                    {Divider = React.createElement(Divider)}
                ),
                ChipOutline = React.createElement(
                    View,
                    {tag = "auto-xy stroke-default radius-circle", LayoutOrder = 2},
                    {
                        Chip = React.createElement(
                            Chip,
                            {
                                testId = "--sdui-ai-overview-toggle",
                                text = expandButtonText,
                                trailing = IconName.ChevronLargeDown,
                                size = ChipSize.Large,
                                variant = ChipVariant.Utility,
                                onActivated = v11.onExpand,
                            }
                        ),
                    }
                ),
                TrailingLine = React.createElement(
                    View,
                    {tag = "grow", LayoutOrder = 3},
                    {Divider = React.createElement(Divider)}
                ),
            }
        )

    return createElement(View, v12, v13)
end)