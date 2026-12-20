-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button.ActionBar
-- Decompile time: 15.51 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local React = require(Parent_3.React)
local Cryo = require(Parent_3.Cryo)
local RoactGamepad = require(Parent_3.RoactGamepad)
local t = require(Parent_3.t)
local FitFrameOnAxis = (require(Parent_3.FitFrame)).FitFrameOnAxis
local Button = require(Parent_4.Button)
local ComboButton = require(Parent_4.ComboButton)
local IconButton = require(Parent_4.IconButton)
local TextButton = require(Parent_4.TextButton)
local ButtonType = require(Parent_4.Enum.ButtonType)
local withStyle = require(Parent_2.Core.Style.withStyle)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getPageMargin = require(Parent.Container.getPageMargin)
local Constants = require(Parent.Style.Constants)
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local u65 = Roact.PureComponent:extend("ActionBar")

function u65.init(a1) -- Line: 33; upvalues: RoactGamepad (val), Roact (val)
    a1.buttonRefs = a1.props.isRoactGamepadEnabled and RoactGamepad.createRefCache() or {}
    a1.state = {frameWidth = 0}
    local frameRef = a1.props.frameRef or Roact.createRef()
    a1.frameRef = frameRef

    function a1.updateFrameSize(a1_2) -- Line: 42; upvalues: a1 (val)
        local X = a1_2.AbsoluteSize.X

        if X ~= a1.state.frameWidth then
            a1:setState({frameWidth = X})
        end

        if a1.props.onAbsoluteSizeChanged then
            a1.props.onAbsoluteSizeChanged(a1_2.AbsoluteSize)
        end
    end

    function a1.getGamepadNextSelectionLeft(a1_2, a2) -- Line: 55; upvalues: a1 (val)
        return a1_2 > 1 and a1.buttonRefs[a1_2 - 1] or nil
    end

    function a1.getGamepadNextSelectionRight(a1_2, a2) -- Line: 59; upvalues: a1 (val)
        return a1_2 < a2 and a1.buttonRefs[a1_2 + 1] or nil
    end
end

local strictInterface = t.strictInterface
local v1 = {
    button = t.optional(
        t.union(
            t.strictInterface({props = Button.validateProps}),
            t.strictInterface({props = ComboButton.validateProps})
        )
    ),
    buttonOverride = t.optional(t.table),
    iconSize = t.optional(t.number),
    buttonHeight = t.optional(t.number),
    buttonPadding = t.optional(t.number),
    enableButtonAtStart = t.optional(t.boolean),
    icons = t.optional(
        t.array(
            t.strictInterface({props = IconButton.validateProps})
        )
    ),
    marginOverride = t.optional(
        t.strictInterface({
            left = t.number,
            right = t.number,
            top = t.number,
            bottom = t.number,
        })
    ),
    horizontalAlignment = t.optional(t.enum(Enum.HorizontalAlignment)),
    onAbsoluteSizeChanged = t.optional(t.callback),
}
v1[Roact.Children] = (t.optional(t.table))
v1.NextSelectionLeft = t.optional(t.table)
v1.NextSelectionRight = t.optional(t.table)
v1.NextSelectionUp = t.optional(t.table)
v1.NextSelectionDown = t.optional(t.table)
v1.frameRef = t.optional(t.table)
v1.textButtons = t.optional(
    t.array(
        t.strictInterface({props = TextButton.validateProps})
    )
)
v1.isRoactGamepadEnabled = t.optional(t.boolean)
v1.testId = t.optional(t.string)
u65.validateProps = strictInterface(v1)
u65.defaultProps = {
    iconSize = 36,
    buttonHeight = 48,
    buttonPadding = 12,
    isRoactGamepadEnabled = true,
    testId = "--uiblox-action-bar",
    horizontalAlignment = Enum.HorizontalAlignment.Center,
}

function u65.render(a1)
    -- Line: 136
    -- upvalues: withStyle (val), getPageMargin (val), IconSize (val), Constants (val), UIBloxConfig (val), Cryo (val)
    -- upvalues: Roact (val), RoactGamepad (val), React (val), IconButton (val), TextButton (val), ComboButton (val)
    -- upvalues: ButtonType (val), Button (val), FitFrameOnAxis (val)
    return withStyle(function(a1_2)
        -- Line: 137
        -- upvalues: getPageMargin (upval), a1 (val), IconSize (upval), Constants (upval), UIBloxConfig (upval)
        -- upvalues: Cryo (upval), Roact (upval), RoactGamepad (upval), React (upval), IconButton (upval)
        -- upvalues: TextButton (upval), ComboButton (upval), ButtonType (upval), Button (upval), FitFrameOnAxis (upval)
        local v1, v2, v3, v4, v5, v6, v7
        local v8 = getPageMargin(a1.state.frameWidth)
        local v9 = a1.state.frameWidth - v8 * 2
        local Medium = IconSize.Medium
        local marginOverride = if not a1.props.marginOverride then
            {
                top = 0,
                left = v8,
                right = v8,
                bottom = Constants.Layout.ActionBar.PositionOffset,
            }
        else
            a1.props.marginOverride
        local v10 = 0

        if a1.props.icons and #a1.props.icons then
            v10 = #a1.props.icons
        end

        local v11 = 0

        if a1.props.textButtons and #a1.props.textButtons then
            v11 = #a1.props.textButtons
        end

        local v12 = if a1.props.button ~= nil then
            1
        else
            if not UIBloxConfig.enableActionBarButtonOverride then
                0
            else
                if a1.props.buttonOverride == nil then 0 else 1
        local v13 = false

        if a1.props.enableButtonAtStart == true then
            v13 = v12 ~= 0
        end

        local v14 = v11 + v10 + v12
        local v15 = {}

        if v10 ~= 0 then
            local Frame, Tag, buttonRefs, createElement

            for i, v in ipairs(a1.props.icons) do
                v3 = v13 and i + v12 or i
                v4 = {layoutOrder = v3, iconSize = Medium}
                v5 = Cryo.Dictionary.join(v4, v.props)

                if not a1.props.isRoactGamepadEnabled then
                    buttonRefs = a1.buttonRefs
                    v6 = a1.buttonRefs[v3] or Roact.createRef()
                    buttonRefs[v3] = v6
                end

                createElement = Roact.createElement
                Frame = if not a1.props.isRoactGamepadEnabled then
                    "Frame"
                else
                    RoactGamepad.Focusable.Frame
                v7 = {
                    key = "Button" .. tostring(v3),
                    Size = UDim2.fromOffset(a1.props.iconSize, a1.props.iconSize),
                    BackgroundTransparency = 1,
                }
                v7[Roact.Ref] = a1.buttonRefs[v3]
                v7.NextSelectionUp = nil
                v7.NextSelectionDown = nil
                v7.NextSelectionLeft = a1.getGamepadNextSelectionLeft(v3, v14)
                v7.NextSelectionRight = a1.getGamepadNextSelectionRight(v3, v14)
                v7.inputBindings = if not a1.props.isRoactGamepadEnabled then
                    nil
                else
                    {
                        Activated = v5.onActivated
                            and RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonA, v5.onActivated)
                            or nil,
                    }
                Tag = React.Tag
                v7[Tag] = if not a1.props.testId then
                    nil
                else
                    ("data-testid=%*--icon-button"):format(a1.props.testId)

                table.insert(
                    v15,
                    (createElement(
                        Frame,
                        v7,
                        {Icon = Roact.createElement(IconButton, v5)}
                    ))
                )
            end
        end

        if v11 ~= 0 then
            local Frame_2, buttonRefs_2, createElement_2

            for i2, i3 in ipairs(a1.props.textButtons) do
                v3 = (if not v13 then i2 else i2 + v12) + v10
                v4 = {layoutOrder = v3}
                v5 = Cryo.Dictionary.join(v4, i3.props)

                if not a1.props.isRoactGamepadEnabled then
                    buttonRefs_2 = a1.buttonRefs
                    v6 = a1.buttonRefs[v3] or Roact.createRef()
                    buttonRefs_2[v3] = v6
                end

                createElement_2 = Roact.createElement
                Frame_2 = if not a1.props.isRoactGamepadEnabled then
                    "Frame"
                else
                    RoactGamepad.Focusable.Frame
                v7 = {
                    key = "Button" .. tostring(v3),
                    Size = UDim2.fromOffset(0, a1.props.iconSize),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                }
                v7[Roact.Ref] = a1.buttonRefs[v3]
                v7.NextSelectionUp = nil
                v7.NextSelectionDown = nil
                v7.NextSelectionLeft = a1.getGamepadNextSelectionLeft(v3, v14)
                v7.NextSelectionRight = a1.getGamepadNextSelectionRight(v3, v14)
                v7.inputBindings = if not a1.props.isRoactGamepadEnabled then
                    nil
                else
                    {
                        Activated = v5.onActivated
                            and RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonA, v5.onActivated)
                            or nil,
                    }

                table.insert(
                    v15,
                    (createElement_2(
                        Frame_2,
                        v7,
                        {TextButton = Roact.createElement(TextButton, v5)}
                    ))
                )
            end
        end

        if v12 ~= 0 then
            local buttonOverride
            local v16 = UDim2.fromOffset(v9 - v10 * (a1.props.iconSize + a1.props.buttonPadding), a1.props.buttonHeight)
            v1 = if not v13 then v10 + 1 else 1
            v2 = nil
            local v17 = nil

            if not UIBloxConfig.enableActionBarButtonOverride or not a1.props.buttonOverride then
                v2 = ComboButton.validateProps(a1.props.button.props)
                local v18 = {layoutOrder = v1, size = v16}
                v17 = Cryo.Dictionary.join(v18, a1.props.button.props)

                if not v2 and v17.buttonType == nil then
                    local PrimarySystem = if v10 ~= 0 then
                        ButtonType.PrimaryContextual
                    else
                        ButtonType.PrimarySystem
                    v17.buttonType = PrimarySystem
                end
            end

            if not a1.props.isRoactGamepadEnabled then
                local buttonRefs_3 = a1.buttonRefs
                v3 = a1.buttonRefs[v1] or Roact.createRef()
                buttonRefs_3[v1] = v3
            end

            local createElement_3 = Roact.createElement
            local Frame_3 = if not a1.props.isRoactGamepadEnabled then
                "Frame"
            else
                RoactGamepad.Focusable.Frame
            v6 = {key = "Button" .. v1, Size = v16, BackgroundTransparency = 1}
            v6[Roact.Ref] = a1.buttonRefs[v1]
            v6.NextSelectionUp = nil
            v6.NextSelectionDown = nil
            v6.NextSelectionLeft = a1.getGamepadNextSelectionLeft(v1, v14)
            v6.NextSelectionRight = a1.getGamepadNextSelectionRight(v1, v14)
            v6.inputBindings = if not a1.props.isRoactGamepadEnabled then
                nil
            else
                {
                    Activated = if v2 then
                        nil
                    else
                        if not UIBloxConfig.enableActionBarButtonOverride then
                            RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonA, v17.onActivated)
                        else
                            if a1.props.buttonOverride then
                                nil
                            else
                                RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonA, v17.onActivated),
                }
            local Tag_2 = React.Tag
            v6[Tag_2] = if not a1.props.testId then
                nil
            else
                ("data-testid=%*--primary-button"):format(a1.props.testId)
            local v19 = {}

            if not UIBloxConfig.enableActionBarButtonOverride or not a1.props.buttonOverride then
                v7 = if not v2 then Button else ComboButton
                buttonOverride = Roact.createElement(v7, v17)
            else
                buttonOverride = a1.props.buttonOverride
            end

            v19.Icon = buttonOverride
            table.insert(v15, if not v13 then v14 else 1, (createElement_3(Frame_3, v6, v19)))
        end

        if a1.props[Roact.Children] then
            v15 = a1.props[Roact.Children]
        end

        local createElement_5 = Roact.createElement
        v1 = if not a1.props.isRoactGamepadEnabled then
            FitFrameOnAxis
        else
            RoactGamepad.Focusable[FitFrameOnAxis]
        v2 = {
            BackgroundTransparency = 1,
            minimumSize = UDim2.new(1, 0, 0, a1.props.buttonHeight),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = a1.props.horizontalAlignment,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Position = UDim2.new(0, 0, 1, 0),
            AnchorPoint = Vector2.new(0, 1),
            contentPadding = UDim.new(0, 12),
        }
        v2[Roact.Ref] = a1.frameRef
        v2[Roact.Change.AbsoluteSize] = a1.updateFrameSize
        v2.margin = marginOverride
        v2.NextSelectionLeft = a1.props.NextSelectionLeft
        v2.NextSelectionRight = a1.props.NextSelectionRight
        v2.NextSelectionUp = a1.props.NextSelectionUp
        v2.NextSelectionDown = a1.props.NextSelectionDown

        return createElement_5(v1, v2, v15)
    end)
end

function u65.didMount(a1) -- Line: 352
    if a1.frameRef.current then
        a1.updateFrameSize(a1.frameRef.current)
    end
end

local v2 = Roact.forwardRef(function(a1, a2) -- Line: 358; upvalues: Roact (val), u65 (val), Cryo (val)
    return Roact.createElement(
        u65,
        Cryo.Dictionary.join(
            a1,
            {frameRef = a2}
        )
    )
end)
v2.validateProps = u65.validateProps

return v2