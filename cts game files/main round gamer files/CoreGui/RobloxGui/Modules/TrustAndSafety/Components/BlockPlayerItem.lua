-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.BlockPlayerItem
-- Decompile time: 6.11 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Checkbox = (require(CorePackages.Packages.Foundation)).Checkbox
local t = require(CorePackages.Packages.t)
local Parent_2 = script.Parent.Parent
local Dependencies = require(Parent_2.Dependencies)
local Divider = require(Dependencies.Divider)
local ThemedTextLabel = require(Dependencies.ThemedTextLabel)
local withStyle = UIBlox.Style.withStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local v1 = Roact.PureComponent:extend("BlockPlayerItem")
v1.validateProps = t.strictInterface({
    layoutOrder = t.optional(t.number),
    size = t.UDim2,
    text = t.string,
    description = t.string,
    icon = t.union(t.string, t.table),
    iconSize = t.UDim2,
    isDisabled = t.optional(t.boolean),
    isCheckBoxSelected = t.boolean,
    onCheckBoxActivated = t.callback,
})
v1.defaultProps = {isDisabled = false, isCheckBoxSelected = false}

function v1.init(a1) -- Line: 39
    function a1.onClicked() -- Line: 40; upvalues: a1 (val)
        if a1.props.onCheckBoxActivated and not a1.props.isDisabled then
            a1.props.onCheckBoxActivated(not a1.props.isCheckBoxSelected)
        end
    end
end

function v1.render(a1)
    -- Line: 47
    -- upvalues: withStyle (val), Roact (val), ImageSetLabel (val), Checkbox (val), ThemedTextLabel (val), Divider (val)
    local props = a1.props
    return withStyle(function(a1_2)
        -- Line: 50
        -- upvalues: Roact (upval), props (val), a1 (val), ImageSetLabel (upval), Checkbox (upval)
        -- upvalues: ThemedTextLabel (upval), Divider (upval)
        local Theme = a1_2.Theme
        local createElement = Roact.createElement
        local v1 = {
            BackgroundTransparency = 1,
            LayoutOrder = props.layoutOrder,
            Size = props.size,
            AutoButtonColor = false,
            BorderSizePixel = 0,
            Text = "",
        }
        v1[Roact.Event.Activated] = a1.onClicked
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Image = props.icon,
            ImageTransparency = if not props.isDisabled then nil else 0.5,
            Position = UDim2.new(0, 16, 0.5, 0),
            Size = props.iconSize,
        }
        v2.BlockIcon = createElement_2(ImageSetLabel, v3)
        v2.CheckBoxFrame = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -20, 0.5, 0),
                Size = UDim2.fromOffset(24, 24),
            },
            {
                CheckBox = Roact.createElement(
                    Checkbox,
                    {
                        label = "",
                        isDisabled = props.isDisabled,
                        onActivated = props.onCheckBoxActivated,
                        isChecked = props.isCheckBoxSelected,
                    }
                ),
            }
        )
        local createElement_5 = Roact.createElement
        v3 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 60, 0.5, 0),
            Size = UDim2.new(1, -124, 1, 0),
        }
        local v4 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4),
                }
            ),
        }
        local createElement_7 = Roact.createElement
        local v5 = {
            LayoutOrder = 1,
            fontKey = "SubHeader1",
            themeKey = "TextEmphasis",
            TextTransparency = if not props.isDisabled then nil else 0.5,
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = props.text,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
        v4.Text = createElement_7(ThemedTextLabel, v5)
        local createElement_8 = Roact.createElement
        v5 = {
            LayoutOrder = 2,
            fontKey = "Footer",
            TextWrapped = true,
            themeKey = "TextDefault",
            LineHeight = 1.25,
            TextTransparency = if not props.isDisabled then nil else 0.5,
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = props.description,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
        v4.Description = createElement_8(ThemedTextLabel, v5)
        v2.TextFrame = createElement_5("Frame", v3, v4)
        v2.Divider = Roact.createElement(
            Divider,
            {Position = UDim2.new(0, 0, 1, 0)}
        )

        return createElement("TextButton", v1, v2)
    end)
end

return v1