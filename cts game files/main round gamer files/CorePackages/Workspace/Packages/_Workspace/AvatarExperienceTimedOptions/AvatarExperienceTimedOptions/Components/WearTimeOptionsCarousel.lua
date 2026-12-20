-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.WearTimeOptionsCarousel
-- Decompile time: 9.39 ms

local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local View = Foundation.View
local Enums = Foundation.Enums

require(Parent.AvatarExperienceCommon)

local WearTimeOptionButton = require(script.Parent.WearTimeOptionButton)
local AXTooltip = (require(Parent.AvatarExperienceUIKit)).AXTooltipComponents.AXTooltip

return function(a1)
    -- Line: 27
    -- upvalues: useTokens (val), useLocalization (val), React (val), WearTimeOptionButton (val), View (val), Text (val)
    -- upvalues: Foundation (val), Enums (val), AXTooltip (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization({
        wearTimeOptions = "Feature.Durables.ItemDetails.WearTimeOptions.Title",
        tooltipText = "Feature.Durables.FTUX.Tooltip",
    })
    local v3, u10 = React.useState(false)

    React.useEffect(
        function() -- Line: 36; upvalues: u10 (val)
            local u3 = task.delay(
                5,
                function() -- Line: 37; upvalues: u10 (upval)
                    u10(false)
                end
            )
            return function() -- Line: 41; upvalues: u3 (val)
                task.cancel(u3)
            end
        end,
        {}
    )

    local u19, u20 = React.useState(function() -- Line: 46; upvalues: a1 (val)
        for i, j in a1.options do
            if j.selected then
                return i
            end
        end

        return 1
    end)
    local useMemo = React.useMemo
    local v4 = {a1.options, u19, a1.onOptionActivated}
    local v5 = useMemo(
        function() -- Line: 57; upvalues: a1 (val), React (upval), WearTimeOptionButton (upval), u19 (val), u20 (val)
            local createElement, v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1.options, v3, v4 do
                createElement = React.createElement
                v1 = {
                    option = {days = j.days, price = j.price, selected = i == u19},
                    onActivated = function() -- Line: 66; upvalues: u20 (upval), i (val), a1 (upval)
                        u20(i)

                        if a1.onOptionActivated then
                            a1.onOptionActivated(i)
                        end
                    end,
                    LayoutOrder = i,
                }
                v2[i] = (createElement(WearTimeOptionButton, v1))
            end

            return v2
        end,
        v4
    )

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y col gap-medium", LayoutOrder = a1.LayoutOrder},
        {
            Heading = React.createElement(
                View,
                {tag = "auto-xy row gap-xxsmall align-y-center", LayoutOrder = 1},
                {
                    HeadingText = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            Text = v2.wearTimeOptions,
                            textStyle = v1.Color.Content.Emphasis,
                            fontStyle = {
                                Font = v1.Typography.TitleLarge.Font,
                                FontSize = v1.FontSize.FontSize_500,
                            },
                            AutomaticSize = Enum.AutomaticSize.XY,
                        }
                    ),
                    InfoIconContainer = React.createElement(
                        View,
                        {tag = "auto-xy", LayoutOrder = 2},
                        {
                            InfoIcon = React.createElement(
                                Foundation.IconButton,
                                {
                                    icon = Enums.IconName.CircleI,
                                    size = Enums.IconSize.Small,
                                    onActivated = function() -- Line: 144; upvalues: u10 (val)
                                        u10(true)
                                    end,
                                }
                            ),
                            Tooltip = React.createElement(
                                AXTooltip,
                                {
                                    popoverSide = "Top",
                                    isOpen = v3,
                                    tooltipText = v2.tooltipText,
                                    maxWidth = v1.Size.Size_1200 * 3,
                                    onTooltipActivated = function() -- Line: 153; upvalues: u10 (val)
                                        u10(false)
                                    end,
                                }
                            ),
                        }
                    ),
                }
            ),
            CarouselContainer = if not a1.useWrapping then
                React.createElement(
                    View,
                    {
                        tag = "size-full-0",
                        LayoutOrder = 2,
                        Size = UDim2.new(1, 0, 0, v1.Size.Size_1200),
                    },
                    {
                        ScrollingFrame = React.createElement(
                            "ScrollingFrame",
                            {
                                ScrollBarThickness = 0,
                                BorderSizePixel = 0,
                                BackgroundTransparency = 1,
                                ClipsDescendants = false,
                                Selectable = false,
                                Size = UDim2.new(1, 0, 1, 0),
                                CanvasSize = UDim2.new(0, 0, 0, v1.Size.Size_1200),
                                AutomaticCanvasSize = Enum.AutomaticSize.X,
                                ScrollingDirection = Enum.ScrollingDirection.X,
                                ElasticBehavior = Enum.ElasticBehavior.Always,
                            },
                            (React.createElement(
                                View,
                                {tag = "row gap-medium align-y-center auto-xy"},
                                {
                                    Options = React.createElement(React.Fragment, nil, v5),
                                }
                            ))
                        ),
                    }
                )
            else
                React.createElement(
                    View,
                    {
                        tag = "row wrap gap-medium align-y-center size-full-0 auto-y",
                        LayoutOrder = 2,
                        wrap = true,
                    },
                    v5
                ),
        }
    )
end