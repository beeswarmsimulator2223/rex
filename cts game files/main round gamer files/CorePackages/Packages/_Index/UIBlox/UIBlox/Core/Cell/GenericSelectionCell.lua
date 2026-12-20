-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Cell.GenericSelectionCell
-- Decompile time: 7.04 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local Cryo = require(Parent_2.Cryo)
local t = require(Parent_2.t)
local withStyle = require(Parent.Core.Style.withStyle)
local ControlState = require(Parent_2.UIBlox.Core.Control.Enum.ControlState)
local GenericCell = require(Parent_2.UIBlox.Core.Cell.GenericCell)
local ImageSetComponent = require(Parent_2.UIBlox.Core.ImageSet.ImageSetComponent)
local u42 = Roact.PureComponent:extend("GenericSelectionCell")
local u43 = {
    [ControlState.Default] = "BackgroundDefault",
    [ControlState.Hover] = "BackgroundOnHover",
    [ControlState.Pressed] = "BackgroundOnPress",
}
local u50 = {
    [ControlState.Default] = "IconDefault",
    [ControlState.Hover] = "IconEmphasis",
    [ControlState.Pressed] = "IconDefault",
}

local function getCellStyle(a1, a2, a3) -- Line: 30; upvalues: ControlState (val)
    local v1 = a1[a2] or a1[ControlState.Default]
    local v2 = {
        Color = a3.Theme[v1].Color,
        Transparency = a3.Theme[v1].Transparency,
    }

    if a2 == ControlState.Default or a2 == ControlState.Disabled then
        v2.Transparency = 1
    end

    return v2
end

local function getIconStyle(a1, a2, a3) -- Line: 47; upvalues: ControlState (val)
    local v1 = a1[a2] or a1[ControlState.Default]
    local v2 = {
        Color = a3.Theme[v1].Color,
        Transparency = a3.Theme[v1].Transparency,
    }

    if a2 == ControlState.Disabled or a2 == ControlState.Pressed then
        v2.Transparency = 0.5 * v2.Transparency + 0.5
    end

    return v2
end

local function getTextStyle(a1, a2) -- Line: 63; upvalues: ControlState (val)
    local v1 = {Color = a1.Color, Transparency = a1.Transparency}

    if a2 == ControlState.Disabled or a2 == ControlState.Pressed then
        v1.Transparency = 0.5 * v1.Transparency + 0.5
    end

    return v1
end

u42.validateProps = t.strictInterface({
    text = t.string,
    subtitleText = t.optional(t.string),
    defaultImage = t.union(t.string, t.table),
    selectedImage = t.union(t.string, t.table),
    defaultImageSize = t.number,
    selectedImageSize = t.number,
    onActivated = t.optional(t.callback),
    isSelected = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    useDefaultControlState = t.optional(t.boolean),
    controlRef = t.optional(t.table),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    SelectionImageObject = t.optional(t.table),
})
u42.defaultProps = {isSelected = false}

function u42.init(a1) -- Line: 121; upvalues: ControlState (val)
    a1.state = {controlState = ControlState.Default}

    function a1.onStateChanged(a1_2, a2) -- Line: 126; upvalues: a1 (val)
        a1:setState({controlState = a2})
    end
end

function u42.render(a1)
    -- Line: 133
    -- upvalues: withStyle (val), ControlState (val), getIconStyle (val), u50 (val), getCellStyle (val), u43 (val)
    -- upvalues: Roact (val), GenericCell (val), ImageSetComponent (val)
    assert((a1.validateProps(a1.props)))
    return withStyle(function(a1_2)
        -- Line: 136
        -- upvalues: a1 (val), ControlState (upval), getIconStyle (upval), u50 (upval), getCellStyle (upval)
        -- upvalues: u43 (upval), Roact (upval), GenericCell (upval), ImageSetComponent (upval)
        local Font = a1_2.Font
        local Theme = a1_2.Theme
        local Default = a1.props.useDefaultControlState and ControlState.Default
            or a1.state.controlState
        local u18 = getIconStyle(u50, Default, a1_2)
        local v1 = getCellStyle(u43, Default, a1_2)
        local TextEmphasis = Theme.TextEmphasis
        local v2 = {Color = TextEmphasis.Color, Transparency = TextEmphasis.Transparency}

        if Default == ControlState.Disabled or Default == ControlState.Pressed then
            v2.Transparency = 0.5 * v2.Transparency + 0.5
        end

        local TextDefault = Theme.TextDefault
        local v3 = {Color = TextDefault.Color, Transparency = TextDefault.Transparency}

        if Default == ControlState.Disabled or Default == ControlState.Pressed then
            v3.Transparency = 0.5 * v3.Transparency + 0.5
        end

        local Divider = Theme.Divider
        local createElement = Roact.createElement
        local v4 = GenericCell
        local v5 = {
            titleText = a1.props.text,
            colorStyle = v1,
            textStyle = v2,
            fontStyle = Font.Header2,
            subtitleText = a1.props.subtitleText,
            subtitleTextStyle = v3,
            subtitleFontStyle = Font.Body,
            rightContentWidth = a1.props.defaultImageSize,
            onActivated = a1.props.onActivated,
            dividerStyle = Divider,
            isDisabled = a1.props.isDisabled,
        }
        v5[Roact.Ref] = a1.props.controlRef
        v5.NextSelectionUp = a1.props.NextSelectionUp
        v5.NextSelectionDown = a1.props.NextSelectionDown
        v5.NextSelectionLeft = a1.props.NextSelectionLeft
        v5.NextSelectionRight = a1.props.NextSelectionRight
        v5.SelectionImageObject = a1.props.SelectionImageObject

        function v5.renderRightContent()
            -- Line: 166
            -- upvalues: Roact (upval), a1 (upval), ImageSetComponent (upval), u18 (val)
            local createElement = Roact.createElement
            local v1 = {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.new(0, a1.props.defaultImageSize, 1, 0),
            }
            local v2 = {}
            local createElement_2 = Roact.createElement
            local Label = ImageSetComponent.Label
            local v3 = {
                BackgroundTransparency = 1,
                Image = a1.props.defaultImage,
                Size = UDim2.new(0, a1.props.defaultImageSize, 0, a1.props.defaultImageSize),
                ImageColor3 = u18.Color,
                ImageTransparency = u18.Transparency,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
            }
            local v4 = {}
            local isSelected = a1.props.isSelected
                and Roact.createElement(
                    ImageSetComponent.Label,
                    {
                        BackgroundTransparency = 1,
                        Image = a1.props.selectedImage,
                        Size = UDim2.new(0, a1.props.selectedImageSize, 0, a1.props.selectedImageSize),
                        ImageColor3 = u18.Color,
                        ImageTransparency = u18.Transparency,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                    }
                )
            v4.SelectedImage = isSelected
            v2.SelectionImage = createElement_2(Label, v3, v4)

            return createElement("Frame", v1, v2)
        end

        v5.onStateChanged = a1.onStateChanged

        return createElement(v4, v5)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 198; upvalues: Roact (val), u42 (val), Cryo (val)
    return Roact.createElement(
        u42,
        Cryo.Dictionary.join(
            a1,
            {controlRef = a2}
        )
    )
end)