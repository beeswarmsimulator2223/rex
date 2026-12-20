-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.WorldTouchControls.WorldTouchControlsView
-- Decompile time: 7.59 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize

local function fadeStyle(a1, a2, a3) -- Line: 30; types: a2: Rect, a3: number?
    local u3 = a3 or 0
    return a1:map(function(a1) -- Line: 32; upvalues: a2 (val), u3 (val); types: a1: number
        return {Color3 = a2, Transparency = 1 - (1 - u3) * a1}
    end)
end

local function renderCorner() -- Line: 37; upvalues: React (val)
    return React.createElement(
        "UICorner",
        {CornerRadius = UDim.new(0.5, 0)}
    )
end

local function renderPressArea(a1) -- Line: 43; upvalues: React (val); types: a1: function
    return React.createElement(
        "Frame",
        {
            Active = true,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            [React.Event.InputBegan] = a1,
        }
    )
end

local function renderHoldButton(a1, a2, a3, a4, a5, a6)
    -- Line: 52
    -- upvalues: React (val), View (val), Icon (val), IconSize (val), renderPressArea (val)
    -- types: a3: string, a4: Vector2, a5: function, a6: string
    local createElement = React.createElement
    local v1 = {tag = "anchor-bottom-right", Position = a4, Size = UDim2.fromOffset(56, 56)}
    local Color3 = a1.Color.Surface.Surface_0.Color3
    local u18 = 0.35
    v1.backgroundStyle = a2:map(function(a1) -- Line: 32; upvalues: Color3 (val), u18 (val); types: a1: number
        return {Color3 = Color3, Transparency = 1 - (1 - u18) * a1}
    end)
    v1.testId = a6
    local v2 = {
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0.5, 0)}
        ),
    }
    local createElement_3 = React.createElement
    local v3 = {name = a3, size = IconSize.Medium}
    local Color3_2 = a1.Color.Content.Emphasis.Color3
    local u48 = a1.Color.Content.Emphasis.Transparency or 0
    v3.style = a2:map(function(a1) -- Line: 32; upvalues: Color3_2 (val), u48 (val); types: a1: number
        return {Color3 = Color3_2, Transparency = 1 - (1 - u48) * a1}
    end)
    v3.AnchorPoint = Vector2.new(0.5, 0.5)
    v3.Position = UDim2.fromScale(0.5, 0.5)
    v2.Icon = createElement_3(Icon, v3)
    v2.PressArea = renderPressArea(a5)

    return createElement(View, v1, v2)
end

return function(a1)
    -- Line: 83
    -- upvalues: Foundation (val), React (val), View (val), renderPressArea (val), renderHoldButton (val)
    -- upvalues: IconName (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local area = a1.area

    if a1.isVisible and area ~= nil and not (area.Width <= 0) and not (area.Height <= 0) then
        local v2 = a1.stickRadius * 2
        local createElement = React.createElement
        local v3 = {
            testId = "WorldTouchControls",
            Position = UDim2.fromOffset(area.Min.X, area.Min.Y),
            Size = UDim2.fromOffset(area.Width, area.Height),
        }
        local v4 = {}
        local createElement_2 = React.createElement
        local v5 = {
            tag = "anchor-bottom-left",
            testId = "WorldTouchControls.Stick",
            Position = UDim2.new(0, 24, 1, -24),
            Size = UDim2.fromOffset(v2, v2),
        }
        local opacity = a1.opacity
        local Color3 = v1.Color.Surface.Surface_0.Color3
        local u47 = 0.5
        v5.backgroundStyle = opacity:map(function(a1)
            -- Line: 32
            -- upvalues: Color3 (val), u47 (val)
            -- types: a1: number
            return {Color3 = Color3, Transparency = 1 - (1 - u47) * a1}
        end)
        local v6 = {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0.5, 0)}
            ),
        }
        local createElement_4 = React.createElement
        local v7 = {
            tag = "anchor-center-center",
            testId = "WorldTouchControls.Knob",
            Position = a1.knobOffset:map(function(a1) -- Line: 105; types: a1: userdata
                return UDim2.new(0.5, a1.X, 0.5, a1.Y)
            end),
            Size = UDim2.fromOffset(48, 48),
        }
        local opacity_2 = a1.opacity
        local Color3_2 = v1.Color.Content.Emphasis.Color3
        local u81 = 0.15
        v7.backgroundStyle = opacity_2:map(function(a1)
            -- Line: 32
            -- upvalues: Color3_2 (val), u81 (val)
            -- types: a1: number
            return {Color3 = Color3_2, Transparency = 1 - (1 - u81) * a1}
        end)
        v6.Knob = createElement_4(
            View,
            v7,
            {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0.5, 0)}
                ),
            }
        )
        v6.PressArea = renderPressArea(a1.onStickInputBegan)
        v4.Stick = createElement_2(View, v5, v6)
        v4.Raise = renderHoldButton(v1, a1.opacity, IconName.ChevronLargeUp, UDim2.new(1, -24, 1, -92), a1.onRaiseInputBegan, "WorldTouchControls.Raise")
        v4.Lower = renderHoldButton(v1, a1.opacity, IconName.ChevronLargeDown, UDim2.new(1, -24, 1, -24), a1.onLowerInputBegan, "WorldTouchControls.Lower")

        return createElement(View, v3, v4)
    end

    return nil
end