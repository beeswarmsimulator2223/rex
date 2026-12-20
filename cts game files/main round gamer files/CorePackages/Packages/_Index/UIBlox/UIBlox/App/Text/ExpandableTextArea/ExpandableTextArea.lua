-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Text.ExpandableTextArea.ExpandableTextArea
-- Decompile time: 12.33 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local Cryo = require(Parent_3.Cryo)
local RoactGamepad = require(Parent_3.RoactGamepad)
local t = require(Parent_3.t)
local withStyle = require(Parent_2.Core.Style.withStyle)
local SpringAnimatedItem = require(Parent_2.Utility.SpringAnimatedItem)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local Images = require(Parent_2.App.ImageSet.Images)
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local ExpandableTextUtils = require(Parent_2.Core.Text.ExpandableText.ExpandableTextUtils)
local withSelectionCursorProvider = require(Parent.SelectionImage.withSelectionCursorProvider)
local CursorType = require(Parent.SelectionCursor.CursorType)
local useCursorByType = require(Parent.SelectionCursor.useCursorByType)
local u61 = 30
local u62 = 5
local u68 = UDim2.new(0, 36, 0, 36)
local u74 = UDim2.new(1, 0, 0, 36)
local u75 = Images["gradient/gradient_0_100"]
local u76 = Images["truncate_arrows/actions_truncationExpand"]
local u77 = Images["truncate_arrows/actions_truncationCollapse"]
local u78 = {dampingRatio = 1, frequency = 3.5}
local u79 = {dampingRatio = 1, frequency = 3.5}
local u82 = SpringAnimatedItem.wrap(ImageSetComponent.Label)
local u87 = Roact.PureComponent:extend("ExpandableTextArea")
u87.validateProps = t.strictInterface({
    Text = t.optional(t.string),
    Position = t.optional(t.UDim2),
    compactNumberOfLines = t.optional(t.number),
    LayoutOrder = t.optional(t.number),
    width = t.optional(t.UDim),
    padding = t.optional(t.Vector2),
    onClick = t.optional(t.callback),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    frameRef = t.optional(t.table),
    gradientColor = t.optional(t.Color3),
    selectionCursor = t.table,
    isRoactGamepadEnabled = t.optional(t.boolean),
})
u87.defaultProps = {compactNumberOfLines = 2, Text = "", isRoactGamepadEnabled = true}

function u87.init(a1) -- Line: 74; upvalues: Roact (val)
    a1.state = {isExpanded = false, frameWidth = 0}

    function a1.onClick() -- Line: 80; upvalues: a1 (val)
        a1:setState(function(a1) -- Line: 81
            return {isExpanded = not a1.isExpanded}
        end)

        if a1.props.onClick then
            a1.props.onClick(a1.state.isExpanded)
        end
    end

    a1.ref = Roact.createRef()
    a1.layoutRef = Roact.createRef()
end

function u87:getRef() -- Line: 95
    return self.props.frameRef or self.ref
end

function u87:applyFit(a2) -- Line: 99; upvalues: u61 (ref), u62 (ref)
    local v1 = self:getRef()

    if not v1.current then
        return
    end

    local current = v1.current
    local v2 = a2 + u61 + u62
    local width = self.props.width

    if width then
        current.Size = UDim2.new(width.Scale, width.Offset, 0, v2)
        return
    end

    current.Size = UDim2.new(1, 0, 0, v2)
end

function u87.didMount(a1) -- Line: 114
    a1.isMounted = true
    local current = a1.layoutRef.current

    if current then
        a1:applyFit(current.AbsoluteContentSize.y)
    end
end

function u87.willUnmount(a1) -- Line: 123
    a1.isMounted = false
end

function u87.render(a1)
    -- Line: 127
    -- upvalues: u61 (ref), u62 (ref), withStyle (val), withSelectionCursorProvider (val), ExpandableTextUtils (val)
    -- upvalues: RoactGamepad (val), Roact (val), SpringAnimatedItem (val), u78 (val), GenericTextLabel (val), u82 (val)
    -- upvalues: u75 (val), u79 (val), u74 (val), ImageSetComponent (val), u77 (val), u76 (val), u68 (val)
    local Text = a1.props.Text
    local Position = a1.props.Position
    local compactNumberOfLines = a1.props.compactNumberOfLines
    local LayoutOrder = a1.props.LayoutOrder
    local width = a1.props.width
    local padding = a1.props.padding
    local gradientColor = a1.props.gradientColor
    local u17 = a1:getRef()
    u61 = padding and padding.Y or 30
    u62 = padding and padding.X or 5

    return withStyle(function(a1_2)
        -- Line: 140
        -- upvalues: withSelectionCursorProvider (upval), ExpandableTextUtils (upval), a1 (val), Text (val)
        -- upvalues: compactNumberOfLines (val), u62 (upval), RoactGamepad (upval), Roact (upval), LayoutOrder (val)
        -- upvalues: Position (val), width (val), u17 (val), u61 (upval), SpringAnimatedItem (upval), u78 (upval)
        -- upvalues: GenericTextLabel (upval), u82 (upval), u75 (upval), gradientColor (val), u79 (upval), u74 (upval)
        -- upvalues: ImageSetComponent (upval), u77 (upval), u76 (upval), u68 (upval)
        return withSelectionCursorProvider(function(a1_3)
            -- Line: 141
            -- upvalues: a1_2 (val), ExpandableTextUtils (upval), a1 (upval), Text (upval), compactNumberOfLines (upval)
            -- upvalues: u62 (upval), RoactGamepad (upval), Roact (upval), LayoutOrder (upval), Position (upval)
            -- upvalues: width (upval), u17 (upval), u61 (upval), SpringAnimatedItem (upval), u78 (upval)
            -- upvalues: GenericTextLabel (upval), u82 (upval), u75 (upval), gradientColor (upval), u79 (upval)
            -- upvalues: u74 (upval), ImageSetComponent (upval), u77 (upval), u76 (upval), u68 (upval)
            local u47, v1
            local Theme = a1_2.Theme
            local Font = a1_2.Font
            local v2 = Font.BaseSize * Font.Body.RelativeSize
            local v3, v4 = ExpandableTextUtils.getExpandableTextHeights(Font, a1.state.frameWidth, Text, compactNumberOfLines)
            local v5 = UDim2.new(1, 0, 0, v4 + u62)
            local v6 = UDim2.new(1, 0, 0, v3 + u62)
            local isExpanded = not (v4 < v3) or a1.state.isExpanded

            if not isExpanded then
                u47 = v5
            else
                u47 = v6

                if not u47 then
                    u47 = v5
                end
            end

            local v7 = if not isExpanded then 30 else 0
            local Frame = if not a1.props.isRoactGamepadEnabled then
                "Frame"
            else
                if not v1 then "Frame" else RoactGamepad.Focusable.Frame
            local createElement = Roact.createElement
            local v8 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = LayoutOrder,
                Position = Position,
            }
            local v9 = width and UDim2.new(width.Scale, width.Offset, 0, 0)
                or UDim2.new(1, 0, 0, 0)
            v8.Size = v9
            v8.AutomaticSize = Enum.AutomaticSize.Y
            v8.SelectionImageObject = a1.props.selectionCursor
            v8[Roact.Ref] = u17

            v8[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 174; upvalues: a1 (upval)
                if a1.state.frameWidth ~= a1_2.AbsoluteSize.X then
                    a1:setState({frameWidth = a1_2.AbsoluteSize.X})
                end
            end

            v8.NextSelectionUp = a1.props.NextSelectionUp
            v8.NextSelectionDown = a1.props.NextSelectionDown
            v8.NextSelectionLeft = a1.props.NextSelectionLeft
            v8.NextSelectionRight = a1.props.NextSelectionRight
            v8.inputBindings = if not a1.props.isRoactGamepadEnabled or not v1 then
                nil
            else
                {
                    Activated = RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonA, a1.onClick),
                }
            v9 = {}
            local createElement_2 = Roact.createElement
            local v10 = {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                Padding = UDim.new(0, 10),
            }

            v10[Roact.Change.AbsoluteContentSize] = function(a1_2) -- Line: 198; upvalues: a1 (upval)
                a1:applyFit(a1_2.AbsoluteContentSize.y)
            end

            v10[Roact.Ref] = a1.layoutRef
            v9.Layout = createElement_2("UIListLayout", v10)
            v9.UIPadding = Roact.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, u61)}
            )
            local createElement_4 = Roact.createElement
            local AnimatedFrame = SpringAnimatedItem.AnimatedFrame
            v10 = {
                animatedValues = {height = u47.Y.Offset},
                mapValuesToProps = function(a1) -- Line: 211; upvalues: u47 (val)
                    return {Size = UDim2.new(1, 0, u47.Y.Scale, a1.height)}
                end,
            }
            v10.regularProps = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                LayoutOrder = 0,
                Size = u47,
            }
            v10.springOptions = u78
            local v11 = {}
            local createElement_5 = Roact.createElement
            local v12 = GenericTextLabel
            local v13 = {
                TextWrapped = true,
                BackgroundTransparency = 1,
                colorStyle = Theme.TextDefault,
                fontStyle = Font.Body,
                Size = u47,
                Text = Text,
                TextSize = v2,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
            v11.DescriptionText = createElement_5(v12, v13)
            local v14 = v1

            if v14 then
                local createElement_6 = Roact.createElement
                v13 = {
                    animatedValues = {height = v7},
                    mapValuesToProps = function(a1) -- Line: 239
                        return {Size = UDim2.new(1, 0, 0, a1.height)}
                    end,
                    regularProps = {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 30),
                        Position = UDim2.new(0, 0, 1, 0),
                        AnchorPoint = Vector2.new(0, 1),
                        Image = u75,
                        ImageColor3 = gradientColor or Theme.BackgroundDefault.Color,
                    },
                    springOptions = u79,
                }
                v14 = createElement_6(u82, v13)
            end

            v11.Gradient = v14
            v9.ExpandableContainer = createElement_4(AnimatedFrame, v10, v11)
            local v15 = v1

            if v15 then
                local createElement_7 = Roact.createElement
                v10 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 10),
                }
                v11 = {}
                local createElement_8 = Roact.createElement
                v13 = {
                    Position = UDim2.new(0, 0, 0, -24),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = u74,
                    Text = "",
                }
                v13[Roact.Event.Activated] = a1.onClick
                local v16 = {}
                local createElement_9 = Roact.createElement
                local Label = ImageSetComponent.Label
                local v17 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.new(0.5, 0, 0, 0),
                }
                v17.Image = not (u47 ~= v6) and u77 or u76
                v17.ImageColor3 = Theme.IconEmphasis.Color
                v17.ImageTransparency = Theme.IconEmphasis.Transparency
                v17.Size = u68
                v16.DownArrow = createElement_9(Label, v17)
                v11.PressableButton = createElement_8("TextButton", v13, v16)
                v15 = createElement_7("Frame", v10, v11)
            end

            v9.ButtonContainer = v15

            return createElement(Frame, v8, v9)
        end)
    end)
end

return (Roact.forwardRef(function(a1, a2)
    -- Line: 286
    -- upvalues: useCursorByType (val), CursorType (val), Cryo (val), Roact (val), u87 (val)
    return Roact.createElement(
        u87,
        Cryo.Dictionary.join(
            Cryo.Dictionary.join(
                a1,
                {selectionCursor = useCursorByType(CursorType.RoundedRect)}
            ),
            {frameRef = a2}
        )
    )
end))