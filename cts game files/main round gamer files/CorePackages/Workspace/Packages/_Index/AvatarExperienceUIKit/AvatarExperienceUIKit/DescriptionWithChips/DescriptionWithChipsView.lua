-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.DescriptionWithChips.DescriptionWithChipsView
-- Decompile time: 6.60 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(script.Parent.DescriptionWithChipsTypes)

local DescriptionTextBlock = require(script.Parent.DescriptionTextBlock)
local DescriptionCollapseFrame = require(script.Parent.DescriptionCollapseFrame)
local View = Foundation.View
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Skeleton = Foundation.Skeleton
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local u39 = NumberSequence.new(1, 0)
local u40 = {affordance = StateLayerAffordance.None}
local u45 = Vector2.new(0.5, 0.5)
local u49 = UDim2.fromScale(0.5, 0.5)

return React.forwardRef(function(a1, a2)
    -- Line: 53
    -- upvalues: React (val), View (val), DescriptionTextBlock (val), Skeleton (val), IconName (val)
    -- upvalues: DescriptionCollapseFrame (val), u39 (val), u40 (val), Icon (val), u45 (val), u49 (val), IconSize (val)
    -- types: a1: table
    local paddingTop = a1.paddingTop
    local v1 = {paddingTop}
    local v2 = React.useMemo(
        function() -- Line: 55; upvalues: paddingTop (val)
            return {top = UDim.new(0, paddingTop)}
        end,
        v1
    )
    local canExpand = a1.canExpand
    local fadeColor = a1.fadeColor
    local v3 = {fadeColor}
    local v4 = React.useMemo(
        function() -- Line: 62; upvalues: fadeColor (val)
            return {Transparency = 0, Color3 = fadeColor}
        end,
        v3
    )
    local onContentHeightChanged = a1.onContentHeightChanged
    local v5 = {onContentHeightChanged}
    v3 = React.useCallback(
        function(a1) -- Line: 67; upvalues: onContentHeightChanged (val); types: a1: userdata
            onContentHeightChanged(a1.AbsoluteSize.Y)
        end,
        v5
    )
    local blocks = a1.blocks
    local renderLink = a1.renderLink
    local v6 = {blocks, renderLink}
    local v7 = React.useMemo(
        function()
            -- Line: 73
            -- upvalues: blocks (val), React (upval), View (upval), renderLink (val), DescriptionTextBlock (upval)
            local createElement, v1, v2, v3
            local v4 = {}

            for i, j in blocks do
                if j.kind ~= "link" then
                    v2 = "Text" .. i
                    v4[v2] = (React.createElement(
                        DescriptionTextBlock,
                        {text = j.text, LayoutOrder = i}
                    ))
                else
                    v2 = "Link" .. i
                    createElement = React.createElement
                    v3 = View
                    v1 = {Chip = renderLink(j.url, i)}
                    v4[v2] = (createElement(
                        v3,
                        {tag = "auto-xy", LayoutOrder = i},
                        v1
                    ))
                end
            end

            return v4
        end,
        v6
    )

    if a1.isLoading then
        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                testId = "--item-description-loading",
                padding = v2,
                LayoutOrder = a1.LayoutOrder,
                ref = a2,
            },
            {
                Shimmer = React.createElement(
                    Skeleton,
                    {
                        Size = UDim2.new(1, 0, 0, a1.visibleHeight + a1.paddingBottom),
                    }
                ),
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = "col gap-small size-full-0 auto-y",
            testId = "--item-description",
            padding = v2,
            LayoutOrder = a1.LayoutOrder,
            ref = if not canExpand then a2 else nil,
        },
        {
            Expandable = React.createElement(
                DescriptionCollapseFrame,
                {
                    LayoutOrder = 1,
                    testId = "--item-description-content",
                    height = a1.visibleHeight + a1.paddingBottom,
                    isExpanded = a1.isExpanded,
                },
                {
                    Content = React.createElement(
                        View,
                        {tag = "col gap-small size-full-0 auto-y", onAbsoluteSizeChanged = v3},
                        v7
                    ),
                    Fade = if not (canExpand and not a1.isExpanded) then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                tag = "position-bottom-left anchor-bottom-left size-full-800",
                                ZIndex = 2,
                                testId = "--item-description-fade",
                                backgroundStyle = v4,
                            },
                            {
                                Gradient = React.createElement(
                                    "UIGradient",
                                    {Rotation = 90, Transparency = u39}
                                ),
                            }
                        ),
                }
            ),
            Chevron = if not canExpand then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "size-full-900",
                        LayoutOrder = 2,
                        testId = "--item-description-expand",
                        onActivated = a1.onToggleExpanded,
                        stateLayer = u40,
                        ref = a2,
                    },
                    {
                        Arrow = React.createElement(
                            Icon,
                            {
                                testId = "--item-description-expand-icon",
                                AnchorPoint = u45,
                                Position = u49,
                                name = if not a1.isExpanded then
                                    IconName.ChevronLargeDown
                                else
                                    IconName.ChevronLargeUp,
                                size = IconSize.Large,
                                style = a1.chevronStyle,
                            }
                        ),
                    }
                ),
        }
    )
end)