-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Control.StateLayer
-- Decompile time: 5.78 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local Cryo = require(Parent_3.Cryo)
local useStyle = require(Parent.Style.useStyle)
local useCursor = require(Parent_2.App.SelectionCursor.useCursor)
local Interactable = require(Parent_4.Interactable)
local ControlState = require(Parent_4.Enum.ControlState)
local u27 = {isDisabled = false, selectable = true, affordance = "Background", stateStyle = "Standard"}
u27.anchorPoint = Vector2.new(0.5, 0.5)
u27.position = UDim2.fromScale(0.5, 0.5)
u27.size = UDim2.fromScale(1, 1)
u27.outset = {
    top = UDim.new(0, 0),
    right = UDim.new(0, 0),
    bottom = UDim.new(0, 0),
    left = UDim.new(0, 0),
}
local u59 = ControlState.Initialize.rawValue()
local u60 = {}
u60[ControlState.Initialize.rawValue()] = "Idle"
u60[ControlState.Default.rawValue()] = "Idle"
u60[ControlState.Pressed.rawValue()] = "Press"
u60[ControlState.Hover.rawValue()] = "Hover"
u60[ControlState.Selected.rawValue()] = "Idle"
u60[ControlState.SelectedPressed.rawValue()] = "Press"
u60[ControlState.Disabled.rawValue()] = "Idle"

local function getStateTokens(a1, a2) -- Line: 86; types: a2: string
    if a2 == "Standard" then
        return a1.Color.State
    end

    if a2 == "Inverse" then
        return a1.Inverse.State
    end

    if a2 == "Lighten" then
        return a1.DarkMode.State
    end

    return a1.LightMode.State
end

return React.memo(
    (React.forwardRef(function(a1, a2)
        -- Line: 98
        -- upvalues: Cryo (val), u27 (val), useStyle (val), u60 (val), u59 (val), React (val), useCursor (val)
        -- upvalues: Interactable (val)
        -- types: a1: table
        local u7 = Cryo.Dictionary.join(u27, a1)
        local Tokens = useStyle().Tokens
        local stateStyle = u7.stateStyle
        local State = if stateStyle ~= "Standard" then
            if stateStyle ~= "Inverse" then
                if stateStyle ~= "Lighten" then
                    Tokens.LightMode.State
                else
                    Tokens.DarkMode.State
            else
                Tokens.Inverse.State
        else
            Tokens.Color.State
        local v1 = State[u60[u59]]
        local v2, u29 = React.useBinding(v1.Color3)
        local v3, u34 = React.useBinding(v1.Transparency)
        local v4 = useCursor(u7.cornerRadius)
        local v5 = {
            BackgroundTransparency = 1,
            ref = a2,
            AnchorPoint = u7.anchorPoint,
            Position = u7.position,
            Size = u7.size,
            LayoutOrder = u7.layoutOrder,
            ZIndex = u7.zIndex,
        }
        local v6 = {}

        if u7.cornerRadius ~= nil then
            v6.UICorner = React.createElement(
                "UICorner",
                {CornerRadius = u7.cornerRadius}
            )
        end

        if u7.affordance == "Border" then
            v6.UIStroke = React.createElement(
                "UIStroke",
                {Thickness = Tokens.Stroke.Standard, Color = v2, Transparency = v3}
            )
            v5.BackgroundTransparency = 1
        elseif u7.affordance == "Background" then
            v5.BackgroundColor3 = v2
            v5.BackgroundTransparency = v3
        end

        local outset = u7.outset
        local v7 = UDim2.new(1 + outset.left.Scale + outset.right.Scale, outset.left.Offset + outset.right.Offset, 1 + outset.top.Scale + outset.bottom.Scale, outset.top.Offset + outset.bottom.Offset)
        local v8 = UDim2.new(-outset.left.Scale, -outset.left.Offset, -outset.top.Scale, -outset.top.Offset)
        local useCallback = React.useCallback
        local v9 = {State, u29, u34, u7.onStateChanged}
        local v10 = useCallback(
            function(a1, a2) -- Line: 145; upvalues: State (val), u60 (upval), u29 (val), u34 (val), u7 (val)
                local v1 = State[u60[a2.rawValue()]]
                u29(v1.Color3)
                u34(v1.Transparency)

                if u7.onStateChanged then
                    u7.onStateChanged(a1, a2)
                end
            end,
            v9
        )
        local createElement_3 = React.createElement
        local v11 = {
            Size = v7,
            Position = v8,
            BackgroundTransparency = 1,
            Selectable = not u7.isDisabled and u7.selectable,
            SelectionImageObject = v4,
        }
        v11[React.Event.Activated] = u7.onActivated
        v11.onStateChanged = v10
        v11.isDisabled = u7.isDisabled
        v11.userInteractionEnabled = not u7.isDisabled
        v6.Button = createElement_3(Interactable, v11)

        return React.createElement("Frame", v5, v6)
    end))
)