-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.AnimatedChipGroup.AnimatedChipGroupView
-- Decompile time: 6.65 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagBuildFTUXChipFullBleed = require(BuildExperience.Flags.FFlagBuildFTUXChipFullBleed)
local Chip = Foundation.Chip
local ChipSize = Foundation.Enums.ChipSize
local Radius = Foundation.Enums.Radius
local ScrollView = Foundation.ScrollView
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Visibility = Foundation.Enums.Visibility

local function AnimatedChipSlot(a1)
    -- Line: 43
    -- upvalues: React (val), View (val), Skeleton (val), Radius (val), Chip (val), ChipSize (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "auto-xy", LayoutOrder = a1.index},
        {
            Skeleton = React.createElement(
                Skeleton,
                {
                    LayoutOrder = a1.index,
                    Position = UDim2.fromOffset(0, 0),
                    radius = Radius.Circle,
                    Size = UDim2.fromOffset(a1.tokens.Size.Size_2800, a1.tokens.Size.Size_800),
                    Visible = a1.animationState.hasStarted:map(function(a1) -- Line: 53
                        return not a1
                    end),
                    testId = ("PromptChipGroup.Skeleton%*"):format(a1.index),
                }
            ),
            Chip = React.createElement(
                View,
                {
                    tag = "auto-xy",
                    GroupTransparency = a1.animationState.groupTransparency,
                    Visible = a1.animationState.hasStarted,
                    testId = ("PromptChipGroup.Fade%*"):format(a1.index),
                },
                {
                    Content = React.createElement(
                        Chip,
                        {
                            leading = a1.chip.leading,
                            onActivated = a1.chip.onActivated,
                            size = ChipSize.Medium,
                            text = a1.chip.text,
                            testId = ("PromptChipGroup.Chips--chip-%*"):format(a1.index),
                        }
                    ),
                }
            ),
        }
    )
end

local function createEdgeFade(a1, a2) -- Line: 75; upvalues: React (val), View (val); types: a1: string, a2: number
    local v1 = a1 == "Left"
    return React.createElement(
        View,
        {
            ZIndex = 2,
            tag = "bg-surface-0",
            AnchorPoint = Vector2.new(if not v1 then 1 else 0, 0),
            Position = UDim2.fromScale(if not v1 then 1 else 0, 0),
            Size = UDim2.new(0, a2, 1, 0),
            testId = ("PromptChipGroup.EdgeFade%*"):format(a1),
        },
        {
            Gradient = React.createElement(
                "UIGradient",
                {
                    Rotation = if not v1 then 0 else 180,
                    Transparency = NumberSequence.new(1, 0),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 93
    -- upvalues: React (val), AnimatedChipSlot (val), Skeleton (val), Radius (val), FFlagBuildFTUXChipFullBleed (val)
    -- upvalues: ScrollView (val), Visibility (val), View (val), createEdgeFade (val)
    -- types: a1: table
    local v1, v2
    local v3 = {}

    for i, j in a1.chips do
        v2 = ("Chip%*"):format(i)
        v3[v2] = (React.createElement(
            AnimatedChipSlot,
            {
                animationState = a1.chipAnimationStates[i],
                chip = j,
                index = i,
                tokens = a1.tokens,
            }
        ))
    end

    local v4 = #a1.chips + 1
    local v5 = #a1.chips + a1.skeletonCount

    for k = v4, v5 do
        v1 = ("Skeleton%*"):format(k)
        v3[v1] = (React.createElement(
            Skeleton,
            {
                LayoutOrder = k,
                radius = Radius.Circle,
                Size = UDim2.fromOffset(a1.tokens.Size.Size_2800, a1.tokens.Size.Size_800),
                testId = ("PromptChipGroup.Skeleton%*"):format(k),
            }
        ))
    end

    local edgeMargin = if not FFlagBuildFTUXChipFullBleed then nil else a1.edgeMargin

    if edgeMargin ~= nil then
        v3.CanvasPadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, edgeMargin),
                PaddingRight = UDim.new(0, edgeMargin),
            }
        )
    end

    local v6 = React.createElement(
        ScrollView,
        {
            tag = "size-full-0 auto-y",
            testId = if not (0 < a1.skeletonCount) then nil else "PromptChipGroup.Skeletons",
            layout = {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, a1.tokens.Padding.Small),
            },
            scroll = {
                AutomaticSize = Enum.AutomaticSize.Y,
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                CanvasSize = UDim2.fromScale(0, 1),
                ScrollingDirection = Enum.ScrollingDirection.X,
                scrollBarVisibility = Visibility.None,
            },
        },
        v3
    )
    local createElement_4 = React.createElement
    local v7 = {tag = "size-full-0 auto-y", testId = "PromptChipGroup.Chips", ref = a1.chipGroupRef}
    v2 = {}
    v2.Scroll = if not FFlagBuildFTUXChipFullBleed then v6 else if edgeMargin == nil then v6 else nil
    v2.Bleed = if edgeMargin == nil then
        nil
    else
        React.createElement(
            View,
            {
                tag = "auto-y",
                testId = "PromptChipGroup.Bleed",
                Position = UDim2.fromOffset(-edgeMargin, 0),
                Size = UDim2.new(1, 2 * edgeMargin, 0, 0),
            },
            {
                Scroll = v6,
                EdgeFadeLeft = createEdgeFade("Left", edgeMargin),
                EdgeFadeRight = createEdgeFade("Right", edgeMargin),
            }
        )

    return createElement_4(View, v7, v2)
end