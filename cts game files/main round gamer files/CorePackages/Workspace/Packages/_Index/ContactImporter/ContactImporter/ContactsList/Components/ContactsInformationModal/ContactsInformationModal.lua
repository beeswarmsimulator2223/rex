-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsInformationModal.ContactsInformationModal
-- Decompile time: 2.30 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent_4.dependencies)
local t = dependencies.t
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local IconSize = UIBlox.App.Constant.IconSize
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local withStyle = UIBlox.Style.withStyle
local v1 = Roact.PureComponent:extend("ContactsInformationModal")
v1.validateProps = t.strictInterface({text = t.string, image = t.table, layoutOrder = t.optional(t.number)})

function v1.render(a1)
    -- Line: 32
    -- upvalues: withStyle (val), Roact (val), ImageSetLabel (val), IconSize (val), StyledTextLabel (val)
    return withStyle(function(a1_2)
        -- Line: 33
        -- upvalues: a1 (val), Roact (upval), ImageSetLabel (upval), IconSize (upval), StyledTextLabel (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local props = a1.props

        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.fromScale(1, 0),
                LayoutOrder = props.layoutOrder,
            },
            {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 12),
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    }
                ),
                UIPadding = Roact.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 24), PaddingBottom = UDim.new(0, 36)}
                ),
                IconContainer = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Size = UDim2.fromOffset(120, 132),
                    },
                    {
                        Icon = Roact.createElement(
                            ImageSetLabel,
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 1,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                ImageColor3 = a1_2.Theme.IconEmphasis.Color,
                                ImageTransparency = a1_2.Theme.IconEmphasis.Transparency,
                                Image = props.image,
                                Size = UDim2.fromOffset(IconSize.XLarge, IconSize.XLarge),
                                Position = UDim2.fromScale(0.5, 0.5),
                            }
                        ),
                    }
                ),
                Description = Roact.createElement(
                    StyledTextLabel,
                    {
                        lineHeight = 1.2,
                        layoutOrder = 2,
                        text = props.text,
                        fontStyle = Font.CaptionBody,
                        colorStyle = Theme.TextEmphasis,
                        size = UDim2.fromScale(1, 0),
                        automaticSize = Enum.AutomaticSize.Y,
                        textTruncate = Enum.TextTruncate.AtEnd,
                        textXAlignment = Enum.TextXAlignment.Center,
                        textYAlignment = Enum.TextYAlignment.Top,
                    }
                ),
            }
        )
    end)
end

return v1