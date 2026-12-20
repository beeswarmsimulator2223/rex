-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button.Button
-- Decompile time: 11.71 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_2.Core
local React = require(Parent_3.React)
local Cryo = require(Parent_3.Cryo)
local RoactGamepad = require(Parent_3.RoactGamepad)
local t = require(Parent_3.t)
local Foundation = require(Parent_3.Foundation)
local FoundationButtonUtils = require(Parent_4.FoundationButtonUtils)
local validateImage = require(Core.ImageSet.Validator.validateImage)
local validateFontInfo = require(Core.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Parent_2.Core.Style.Validator.validateTypographyInfo)
local ButtonType = require(Parent_4.Enum.ButtonType)
local StandardButtonSize = require(Core.Button.Enum.StandardButtonSize)
local GenericButton = require(Core.Button.GenericButton)
local ControlState = require(Core.Control.Enum.ControlState)
local isReactTagProp = require(Parent_2.Utility.isReactTagProp)
local Images = require(Parent.ImageSet.Images)
local CursorKind = require(Parent.SelectionImage.CursorKind)
local withSelectionCursorProvider = require(Parent.SelectionImage.withSelectionCursorProvider)
local useCursor = require(Parent_2.App.SelectionCursor.useCursor)
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local u86 = React.PureComponent:extend("Button")
local u87 = {}
u87[ButtonType.Alert] = {[ControlState.Default] = "Alert"}
u87[ButtonType.PrimaryContextual] = {
    [ControlState.Default] = "ContextualPrimaryDefault",
    [ControlState.Hover] = "ContextualPrimaryOnHover",
}
u87[ButtonType.PrimarySystem] = {
    [ControlState.Default] = "SystemPrimaryDefault",
    [ControlState.Hover] = "SystemPrimaryOnHover",
}
u87[ButtonType.Secondary] = {[ControlState.Default] = "SecondaryDefault", [ControlState.Hover] = "SecondaryOnHover"}
local u110 = {}
u110[ButtonType.Alert] = {[ControlState.Default] = "Alert"}
u110[ButtonType.PrimaryContextual] = {[ControlState.Default] = "ContextualPrimaryContent"}
u110[ButtonType.PrimarySystem] = {[ControlState.Default] = "SystemPrimaryContent"}
u110[ButtonType.Secondary] = {[ControlState.Default] = "SecondaryContent", [ControlState.Hover] = "SecondaryOnHover"}
local u129 = {}
u129[ButtonType.Alert] = Images["component_assets/circle_17_stroke_1"]
u129[ButtonType.PrimaryContextual] = Images["component_assets/circle_17"]
u129[ButtonType.PrimarySystem] = Images["component_assets/circle_17"]
u129[ButtonType.Secondary] = Images["component_assets/circle_17_stroke_1"]
local u138 = {}
u138[ButtonType.PrimaryContextual] = Images["component_assets/bulletRight_17"]
u138[ButtonType.PrimarySystem] = Images["component_assets/bulletRight_17"]
local u143 = {
    [ButtonType.Alert] = false,
    [ButtonType.PrimaryContextual] = true,
    [ButtonType.PrimarySystem] = false,
    [ButtonType.Secondary] = false,
}
local u155 = UDim.new(0, 8)
local strictInterface = t.strictInterface
local v1 = {
    [React.Tag] = isReactTagProp,
    ["buttonType"] = t.optional(ButtonType.isEnumValue),
    ["automaticSize"] = t.optional(t.EnumItem),
    ["size"] = t.optional(t.UDim2),
    ["standardSize"] = t.optional(StandardButtonSize.isEnumValue),
    ["maxWidth"] = t.optional(t.numberPositive),
    ["fitContent"] = t.optional(t.boolean),
    ["anchorPoint"] = t.optional(t.Vector2),
    ["position"] = t.optional(t.UDim2),
    ["layoutOrder"] = t.optional(t.number),
    ["icon"] = t.optional(validateImage),
    ["text"] = t.optional(t.string),
    ["inputIcon"] = t.optional(validateImage),
    ["fontStyle"] = t.optional(t.union(t.string, validateFontInfo, validateTypographyInfo)),
    ["buttonTextOverride"] = t.optional(t.table),
    ["isDisabled"] = t.optional(t.boolean),
    ["isLoading"] = t.optional(t.boolean),
    ["isHoverBackgroundEnabled"] = t.optional(t.boolean),
    ["isDelayedInput"] = t.optional(t.boolean),
    ["enableInputDelayed"] = t.optional(t.boolean),
    ["delayInputSeconds"] = t.optional(t.numberPositive),
    ["onActivated"] = t.callback,
    ["onStateChanged"] = t.optional(t.callback),
    ["userInteractionEnabled"] = t.optional(t.boolean),
    ["feedbackType"] = t.optional(t.string),
    ["Selectable"] = t.optional(t.boolean),
    ["NextSelectionDown"] = t.optional(t.table),
    ["NextSelectionUp"] = t.optional(t.table),
    ["NextSelectionLeft"] = t.optional(t.table),
    ["NextSelectionRight"] = t.optional(t.table),
    ["buttonRef"] = t.optional(t.union(t.table, t.callback)),
    ["isRoactGamepadEnabled"] = t.optional(t.boolean),
    ["cursor"] = t.optional(t.any),
    ["DO_NOT_USE_useUIBloxButton"] = t.optional(t.boolean),
}
v1[React.Change.AbsoluteSize] = (t.optional(t.callback))
v1[React.Change.AbsolutePosition] = (t.optional(t.callback))
u86.validateProps = strictInterface(v1)
u86.defaultProps = {
    isDisabled = false,
    isLoading = false,
    isRoactGamepadEnabled = true,
    buttonType = ButtonType.PrimarySystem,
}

function u86.render(a1)
    -- Line: 173
    -- upvalues: withSelectionCursorProvider (val), React (val), RoactGamepad (val), GenericButton (val)
    -- upvalues: CursorKind (val), u143 (val), u129 (val), u138 (val), u87 (val), u110 (val)
    return withSelectionCursorProvider(function(a1_2)
        -- Line: 174
        -- upvalues: a1 (val), React (upval), RoactGamepad (upval), GenericButton (upval), CursorKind (upval)
        -- upvalues: u143 (upval), u129 (upval), u138 (upval), u87 (upval), u110 (upval)
        local isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled
        local createElement = React.createElement
        local v1 = if not isRoactGamepadEnabled then
            GenericButton
        else
            RoactGamepad.Focusable[GenericButton]
        local v2 = {}
        v2[React.Tag] = a1.props[React.Tag]
        v2.Size = a1.props.size
        v2.standardSize = a1.props.standardSize
        v2.maxWidth = a1.props.maxWidth
        v2.fitContent = a1.props.fitContent
        v2.AnchorPoint = a1.props.anchorPoint
        v2.Position = a1.props.position
        v2.LayoutOrder = a1.props.layoutOrder
        local cursor = if not a1.props.cursor then
            a1_2(CursorKind.RoundedRectNoInset)
        else
            a1.props.cursor
        v2.SelectionImageObject = cursor
        v2.icon = a1.props.icon
        v2.text = a1.props.text
        v2.inputIcon = a1.props.inputIcon
        v2.fontStyle = a1.props.fontStyle
        v2.isDisabled = a1.props.isDisabled
        v2.isLoading = a1.props.isLoading
        v2.isHoverBackgroundEnabled = u143[a1.props.buttonType]
        v2.isDelayedInput = a1.props.isDelayedInput
        v2.enableInputDelayed = a1.props.enableInputDelayed
        v2.delayInputSeconds = a1.props.delayInputSeconds
        v2.onActivated = a1.props.onActivated
        v2.onStateChanged = a1.props.onStateChanged
        v2.userInteractionEnabled = a1.props.userInteractionEnabled
        v2.buttonImage = u129[a1.props.buttonType]
        v2.delayedInputImage = u138[a1.props.buttonType]
        v2.buttonStateColorMap = u87[a1.props.buttonType]
        v2.contentStateColorMap = u110[a1.props.buttonType]
        v2.buttonTextOverride = a1.props.buttonTextOverride
        v2.Selectable = a1.props.Selectable
        v2.NextSelectionUp = a1.props.NextSelectionUp
        v2.NextSelectionDown = a1.props.NextSelectionDown
        v2.NextSelectionLeft = a1.props.NextSelectionLeft
        v2.NextSelectionRight = a1.props.NextSelectionRight
        v2.ref = a1.props.buttonRef
        v2.feedbackType = a1.props.feedbackType
        v2[React.Change.AbsoluteSize] = a1.props[React.Change.AbsoluteSize]
        v2[React.Change.AbsolutePosition] = a1.props[React.Change.AbsolutePosition]

        return createElement(v1, v2)
    end)
end

local function u277(a1) -- Line: 227; upvalues: useCursor (val), u155 (val), Cryo (val), React (val), u86 (val)
    return React.createElement(
        u86,
        (Cryo.Dictionary.join(
            {cursor = useCursor(u155)},
            a1
        ))
    )
end

v1 = React.forwardRef(function(a1, a2)
    -- Line: 235
    -- upvalues: UIBloxConfig (val), Foundation (val), Cryo (val), u86 (val), FoundationButtonUtils (val), React (val)
    -- upvalues: RoactGamepad (val), u277 (val)
    if UIBloxConfig.useFoundationButton and not a1.DO_NOT_USE_useUIBloxButton then
        local v1 = Foundation.Hooks.useTokens()
        local v2 = Cryo.Dictionary.join(u86.defaultProps, a1)
        local isRoactGamepadEnabled = v2.isRoactGamepadEnabled
        local u21 = FoundationButtonUtils.getMaxWidth(v2.standardSize, v2.maxWidth)
        local v3 = React.useRef(nil)
        local buttonRef = a1.buttonRef

        if not buttonRef then
            buttonRef = a2

            if not buttonRef then
                buttonRef = v3
            end
        end

        local v4 = {u21, buttonRef}
        React.useLayoutEffect(
            function() -- Line: 246; upvalues: u21 (val), buttonRef (val)
                local u11 = nil

                if u21 and buttonRef and typeof(buttonRef) == "table" and buttonRef.current then
                    u11 = Instance.new("UISizeConstraint")
                    u11.MaxSize = Vector2.new(u21, (1 / 0))
                    u11.Parent = buttonRef.current
                end

                return function() -- Line: 254; upvalues: u11 (ref)
                    if u11 then
                        u11.Parent = nil
                        u11:Destroy()
                    end
                end
            end,
            v4
        )

        local createElement = React.createElement
        local Button = if not isRoactGamepadEnabled then
            Foundation.Button
        else
            RoactGamepad.Focusable[Foundation.Button]
        v4 = {
            variant = FoundationButtonUtils.buttonMapping[v2.buttonType],
            size = FoundationButtonUtils.getSizeMapping(v2.standardSize, v2.size, v1),
            width = FoundationButtonUtils.getWidth(v2.standardSize, v2.size, v2.fitContent),
            icon = FoundationButtonUtils.findIcon(v2.icon),
            text = v2.text,
            isLoading = v2.isLoading,
        }
        local isDisabled = v2.isDisabled

        if not isDisabled then
            isDisabled = true

            if v2.userInteractionEnabled ~= false then
                isDisabled = v2.isDelayedInput and not v2.enableInputDelayed
            end
        end

        v4.isDisabled = isDisabled
        v4.inputDelay = if not v2.isDelayedInput then
            nil
        else
            if not v2.enableInputDelayed then nil else v2.delayInputSeconds or 3
        v4.onActivated = v2.onActivated
        v4.testId = FoundationButtonUtils.getTestId(v2[React.Tag])
        v4.ref = buttonRef
        v4.AnchorPoint = v2.anchorPoint
        v4.Position = v2.position
        v4.LayoutOrder = v2.layoutOrder
        v4.onAbsoluteSizeChanged = v2[React.Change.AbsoluteSize]
        v4.onAbsolutePositionChanged = v2[React.Change.AbsolutePosition]
        v4.Selectable = v2.Selectable
        v4.NextSelectionUp = v2.NextSelectionUp
        v4.NextSelectionDown = v2.NextSelectionDown
        v4.NextSelectionLeft = v2.NextSelectionLeft
        v4.NextSelectionRight = v2.NextSelectionRight

        return createElement(Button, v4)
    end

    return React.createElement(
        u277,
        Cryo.Dictionary.join(
            a1,
            {buttonRef = a1.buttonRef or a2}
        )
    )
end)
v1.validateProps = u86.validateProps

return v1