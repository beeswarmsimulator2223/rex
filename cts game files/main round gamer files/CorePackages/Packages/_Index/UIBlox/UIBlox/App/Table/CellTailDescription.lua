-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Table.CellTailDescription
-- Decompile time: 7.26 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Core = Parent_2.Core
local Parent_3 = Parent_2.Parent
local t = require(Parent_3.t)
local validateColorInfo = require(Core.Style.Validator.validateColorInfo)
local validateFontInfo = require(Core.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Core.Style.Validator.validateTypographyInfo)
local Roact = require(Parent_3.Roact)
local React = require(Parent_3.React)
local withStyle = require(Core.Style.withStyle)
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.ImageSet.getIconSize)
local Images = require(Parent.ImageSet.Images)
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local v1 = Roact.PureComponent:extend("CellTailDescription")
v1.validateProps = t.strictInterface({
    text = t.optional(t.string),
    textColor = t.optional(validateColorInfo),
    textFont = t.optional(t.union(validateFontInfo, validateTypographyInfo)),
    renderTextOverride = t.optional(t.callback),
    showArrow = t.optional(t.boolean),
    infoIcon = t.optional(t.string),
    testId = t.optional(t.string),
})
v1.defaultProps = {showArrow = false, testId = "--uiblox-cell-tail-description"}

function v1.init(a1) -- Line: 44; upvalues: Roact (val), GenericTextLabel (val)
    function a1.getDescription(a1, a2, a3, a4, a5) -- Line: 45; upvalues: Roact (upval), GenericTextLabel (upval)
        local v1 = nil

        if a1 then
            if a5 then
                v1 = a5()
            end

            if not v1 then
                v1 = Roact.createElement(
                    GenericTextLabel,
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = a4,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        Text = a1,
                        colorStyle = a2,
                        fontStyle = a3,
                    }
                )
            end
        end

        return v1
    end
end

function v1.render(a1)
    -- Line: 69
    -- upvalues: withStyle (val), Roact (val), React (val), ImageSetComponent (val), UIBloxConfig (val)
    -- upvalues: getIconSize (val), IconSize (val), Images (val)
    local text = a1.props.text
    local renderTextOverride = a1.props.renderTextOverride
    local showArrow = a1.props.showArrow
    local u10 = a1.props.infoIcon ~= nil

    if not text and not showArrow and not u10 then
        return nil
    end

    return withStyle(function(a1_2)
        -- Line: 79
        -- upvalues: a1 (val), Roact (upval), React (upval), text (val), renderTextOverride (val), showArrow (val)
        -- upvalues: ImageSetComponent (upval), UIBloxConfig (upval), getIconSize (upval), IconSize (upval)
        -- upvalues: Images (upval), u10 (val)
        local v1, v2
        local textColor = a1.props.textColor or a1_2.Theme.TextDefault
        local textFont = a1.props.textFont or a1_2.Font.Body
        local createElement = Roact.createElement
        local v3 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }
        local Tag = React.Tag
        v3[Tag] = if not a1.props.testId then
            nil
        else
            ("data-testid=%*"):format(a1.props.testId)
        local v4 = {}
        local createElement_2 = Roact.createElement
        local v5 = {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8),
        }
        v4.ListLayout = createElement_2("UIListLayout", v5)
        v4.Description = a1.getDescription(text, textColor, textFont, 1, renderTextOverride)

        if not showArrow then
            v2 = nil
        else
            local createElement_3 = Roact.createElement
            local Label = ImageSetComponent.Label
            v5 = {LayoutOrder = 2, BackgroundTransparency = 1}
            v1 = if not UIBloxConfig.enableScalingForSomeEdpIcons then
                UDim2.fromOffset(getIconSize(IconSize.Small), getIconSize(IconSize.Small))
            else
                UDim2.fromOffset(getIconSize(IconSize.Small, a1_2), getIconSize(IconSize.Small, a1_2))
            v5.Size = v1
            v5.Image = Images["icons/navigation/pushRight_small"]
            v5.ImageColor3 = a1_2.Theme.TextEmphasis.Color
            v5.ImageTransparency = a1_2.Theme.TextEmphasis.Transparency
            v2 = createElement_3(Label, v5) or nil
        end

        v4.RightArrow = v2

        if not u10 then
            v2 = nil
        else
            local createElement_4 = Roact.createElement
            local Label_2 = ImageSetComponent.Label
            v5 = {LayoutOrder = 2, BorderSizePixel = 0, BackgroundTransparency = 1}
            v1 = if not UIBloxConfig.enableScalingForSomeEdpIcons then
                UDim2.fromOffset(getIconSize(IconSize.Small), getIconSize(IconSize.Small))
            else
                UDim2.fromOffset(getIconSize(IconSize.Small, a1_2), getIconSize(IconSize.Small, a1_2))
            v5.Size = v1
            v5.Image = a1.props.infoIcon
            v5.ImageColor3 = a1_2.Theme.IconEmphasis.Color
            v5.ImageTransparency = a1_2.Theme.IconEmphasis.Transparency
            v2 = createElement_4(Label_2, v5) or nil
        end

        v4.InfoIcon = v2

        return createElement("Frame", v3, v4)
    end)
end

return v1