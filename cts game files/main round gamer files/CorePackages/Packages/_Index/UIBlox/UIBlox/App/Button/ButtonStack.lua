-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button.ButtonStack
-- Decompile time: 9.31 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local Cryo = require(Parent_2.Cryo)
local RoactGamepad = require(Parent_2.RoactGamepad)
local t = require(Parent_2.t)
local Button = require(Parent_3.Button)
local ButtonType = require(Parent_3.Enum.ButtonType)
local GetTextSize = require(Parent.Core.Text.GetTextSize)
local withStyle = require(Parent.Core.Style.withStyle)
local FitFrameOnAxis = (require(Parent_2.FitFrame)).FitFrameOnAxis
local u42 = Roact.PureComponent:extend("ButtonStack")
u42.validateProps = t.strictInterface({
    buttons = t.array(
        t.strictInterface({
            buttonType = t.optional(ButtonType.isEnumValue),
            props = Button.validateProps,
            isDefaultChild = t.optional(t.boolean),
        })
    ),
    buttonHeight = t.optional(t.numberMin(0)),
    forcedFillDirection = t.optional(t.enum(Enum.FillDirection)),
    marginBetween = t.optional(t.numberMin(0)),
    minHorizontalButtonPadding = t.optional(t.numberMin(0)),
    disableRoactGamepadButtonSelection = t.optional(t.boolean),
    disableGamepadRefs = t.optional(t.boolean),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    frameRef = t.optional(t.table),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
u42.defaultProps = {buttonHeight = 36, marginBetween = 12, minHorizontalButtonPadding = 8, isRoactGamepadEnabled = true}

function u42.init(a1) -- Line: 71; upvalues: RoactGamepad (val)
    a1.buttonRefs = RoactGamepad.createRefCache()
    a1.state = {frameWidth = 0}

    function a1.updateFrameSize(a1_2) -- Line: 78; upvalues: a1 (val)
        local X = a1_2.AbsoluteSize.X

        if X ~= a1.state.frameWidth then
            a1:setState({frameWidth = X})
        end
    end
end

function u42.render(a1)
    -- Line: 88
    -- upvalues: withStyle (val), GetTextSize (val), ButtonType (val), Cryo (val), Roact (val), Button (val)
    -- upvalues: RoactGamepad (val), FitFrameOnAxis (val)
    return withStyle(function(a1_2)
        -- Line: 89
        -- upvalues: a1 (val), GetTextSize (upval), ButtonType (upval), Cryo (upval), Roact (upval), Button (upval)
        -- upvalues: RoactGamepad (upval), FitFrameOnAxis (upval)
        local buttonType, forcedFillDirection, v1, v2, v3, v4
        local Font = a1_2.Font
        local v5 = Font.Body.RelativeSize * Font.BaseSize
        local isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled
        local buttons = a1.props.buttons
        local marginBetween = #buttons > 1 and a1.props.marginBetween or 0
        local v6 = a1.state.frameWidth / #buttons
            - marginBetween * (#buttons - 1) / #buttons
        local v7 = false
        local v8 = nil

        if not a1.props.forcedFillDirection then
            local X

            for i, v in ipairs(buttons) do
                X = (GetTextSize(v.props.text or "", v5, Font.Body.Font, Vector2.new(a1.state.frameWidth, a1.props.buttonHeight), if not v.props.buttonTextOverride then false else v.props.buttonTextOverride.RichText)).X

                if v6 - 2 * a1.props.minHorizontalButtonPadding < X then
                    v7 = true
                    break
                end
            end

            forcedFillDirection = v7 and Enum.FillDirection.Vertical
                or Enum.FillDirection.Horizontal
        else
            v7 = a1.props.forcedFillDirection == Enum.FillDirection.Vertical
            forcedFillDirection = a1.props.forcedFillDirection
        end

        local v9 = v7 and UDim2.new(1, 0, 0, a1.props.buttonHeight)
            or UDim2.new(0, v6, 0, a1.props.buttonHeight)
        local v10 = {}

        for i2, i3 in ipairs(buttons) do
            v1 = {key = tostring(i2)}
            v1.layoutOrder = v7 and #buttons - i2 or i2
            v1.size = v9
            buttonType = i3.buttonType or ButtonType.Secondary
            v1.buttonType = buttonType
            v1.isRoactGamepadEnabled = isRoactGamepadEnabled
            v2 = Cryo.Dictionary.join(v1, i3.props)

            if i3.isDefaultChild then
                v8 = i2
            end

            if not a1.props.disableGamepadRefs and isRoactGamepadEnabled then
                if not a1.props.disableRoactGamepadButtonSelection then
                    v3 = {}
                    v3[Roact.Ref] = a1.buttonRefs[i2]
                    v3.NextSelectionUp = v7 and i2 > 1 and a1.buttonRefs[i2 - 1] or nil
                    v3.NextSelectionDown = v7 and i2 < #buttons and a1.buttonRefs[i2 + 1]
                        or nil
                    v3.NextSelectionLeft = not v7 and i2 > 1 and a1.buttonRefs[i2 - 1] or nil
                    v3.NextSelectionRight = not v7
                        and i2 < #buttons and a1.buttonRefs[i2 + 1]
                        or nil
                else
                    v3 = {}
                    v3[Roact.Ref] = a1.buttonRefs[i2]
                end

                v2 = Cryo.Dictionary.join(v2, v3)
            end

            v4 = Button
            table.insert(v10, (Roact.createElement(v4, v2)))
        end

        local createElement = Roact.createElement
        local v11 = if not isRoactGamepadEnabled then
            FitFrameOnAxis
        else
            RoactGamepad.Focusable[FitFrameOnAxis]
        local v12 = {
            BackgroundTransparency = 1,
            contentPadding = UDim.new(0, marginBetween),
            FillDirection = forcedFillDirection,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            LayoutOrder = 3,
            minimumSize = UDim2.new(1, 0, 0, a1.props.buttonHeight),
        }
        v12[Roact.Ref] = a1.props.frameRef
        v12[Roact.Change.AbsoluteSize] = a1.updateFrameSize
        v12.NextSelectionLeft = if not isRoactGamepadEnabled then nil else a1.props.NextSelectionLeft
        v12.NextSelectionRight = if not isRoactGamepadEnabled then nil else a1.props.NextSelectionRight
        v12.NextSelectionUp = if not isRoactGamepadEnabled then nil else a1.props.NextSelectionUp
        v12.NextSelectionDown = if not isRoactGamepadEnabled then nil else a1.props.NextSelectionDown
        v12.defaultChild = isRoactGamepadEnabled and v8 and a1.buttonRefs[v8] or nil

        return createElement(v11, v12, v10)
    end)
end

local v1 = Roact.forwardRef(function(a1, a2) -- Line: 190; upvalues: Roact (val), u42 (val), Cryo (val)
    return Roact.createElement(
        u42,
        Cryo.Dictionary.join(
            a1,
            {frameRef = a2}
        )
    )
end)
v1.validateProps = u42.validateProps

return v1