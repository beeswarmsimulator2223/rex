-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.ArrowNav.ArrowNavV2
-- Decompile time: 7.77 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local Enums = Foundation.Enums
local Constants = require(AvatarExperienceCommon.Constants)
local useArrowNavScrollBehavior = require(AvatarExperienceCommon.Hooks.useArrowNavScrollBehavior)

return function(a1)
    -- Line: 39
    -- upvalues: useArrowNavScrollBehavior (val), React (val), Constants (val), Foundation (val), Icon (val)
    -- upvalues: Enums (val)
    -- types: a1: table
    local v1 = useArrowNavScrollBehavior({
        navDirection = a1.navDirection,
        onPressHoldInputBegan = a1.onPressHoldInputBegan,
        onPressHoldInputEnded = a1.onPressHoldInputEnded,
        defaultUseProps = a1.defaultUseProps,
    })
    local handleInputBegan = v1.handleInputBegan
    local handleInputEnded = v1.handleInputEnded
    local v2 = React.useCallback(
        function() -- Line: 52
        end,
        {}
    )
    local v3 = "chevron-small-right"

    if a1.navDirection == Constants.NAVIGATION_DIRECTION.IS_LEFT then
        v3 = "chevron-small-left"
    end

    local ActionStandard = a1.tokens.Color.ActionStandard
    local Color3 = a1.tokens.Color.Surface.Surface_0.Color3
    local Transparency = a1.tokens.Color.Surface.Surface_0.Transparency
    local Size_900 = a1.tokens.Size.Size_900
    local Medium = a1.tokens.Padding.Medium
    local Size_700 = a1.tokens.Size.Size_700
    local Size_100 = a1.tokens.Size.Size_100
    local createElement = React.createElement
    local v4 = {
        BorderSizePixel = 0,
        AnchorPoint = a1.AnchorPoint,
        Position = a1.Position,
        Visible = a1.Visible,
        Size = UDim2.fromOffset(Size_900, Size_900 + Medium),
        BackgroundColor3 = Color3,
        BackgroundTransparency = Transparency,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {BackgroundTransparency = 0, BorderSizePixel = 0}
    local v7 = if a1.navDirection ~= Constants.NAVIGATION_DIRECTION.IS_LEFT then
        Vector2.new(1, 0.5)
    else
        Vector2.new(0, 0.5)
    v6.AnchorPoint = v7
    v7 = if a1.navDirection ~= Constants.NAVIGATION_DIRECTION.IS_LEFT then
        UDim2.new(0, 0, 0.5, 0)
    else
        UDim2.new(1, 0, 0.5, 0)
    v6.Position = v7
    v6.Size = UDim2.fromOffset(Size_700, Size_900 + Medium)
    v6.BackgroundColor3 = Color3
    v5.GradientFrame = createElement_2(
        "Frame",
        v6,
        {
            UIGradient = React.createElement(
                "UIGradient",
                {
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.9, 0),
                        (NumberSequenceKeypoint.new(1, 0)),
                    }),
                    Rotation = if a1.navDirection ~= Constants.NAVIGATION_DIRECTION.IS_LEFT then 0 else 180,
                }
            ),
        }
    )
    local createElement_4 = React.createElement
    local View = Foundation.View
    v6 = {}
    v7 = if a1.navDirection ~= Constants.NAVIGATION_DIRECTION.IS_LEFT then
        Vector2.new(1, 0.5)
    else
        Vector2.new(0, 0.5)
    v6.AnchorPoint = v7
    v7 = if a1.navDirection ~= Constants.NAVIGATION_DIRECTION.IS_LEFT then
        UDim2.new(1, 0, 0.5, 0)
    else
        UDim2.new(0, Size_100, 0.5, 0)
    v6.Position = v7
    v6.Size = UDim2.fromOffset(Size_900, Size_900)
    v6.backgroundStyle = ActionStandard.Background
    v6.cornerRadius = UDim.new(0.5, 0)
    v6.onActivated = v2
    v5.InnerFrame = createElement_4(
        View,
        v6,
        {
            ArrowIcon = React.createElement(
                Icon,
                {
                    name = v3,
                    size = Enums.IconSize.Medium,
                    style = ActionStandard.Foreground,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                }
            ),
            StopPropagationOverlay = React.createElement(
                "TextButton",
                {
                    Active = false,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Selectable = false,
                    Size = UDim2.new(1, 0, 1, 0),
                    Text = "",
                    ZIndex = 0,
                    [React.Event.InputBegan] = handleInputBegan,
                    [React.Event.InputEnded] = handleInputEnded,
                }
            ),
        }
    )

    return createElement("Frame", v4, v5)
end