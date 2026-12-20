-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.ReportConfirmation.CheckboxRow
-- Decompile time: 4.41 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local Checkbox = Foundation.Checkbox
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local FFlagCoreUiMigrateUIBloxToFoundation = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local v1 = Roact.PureComponent:extend("CheckboxRow")
v1.defaultProps = {
    height = 28,
    image = "icons/controls/microphone",
    descriptionText = "Description Text",
    checkboxSelected = false,
    actionDisabled = false,
    LayoutOrder = 1,
    onCheckboxActivated = function() -- Line: 28
    end,
}
v1.validateProps = t.interface({
    height = t.number,
    image = t.string,
    descriptionText = t.string,
    checkboxSelected = t.boolean,
    actionDisabled = t.boolean,
    onCheckboxActivated = t.callback,
    LayoutOrder = t.optional(t.number),
})

function v1.render(a1)
    -- Line: 42
    -- upvalues: withFoundationOrUIBloxStyle (val), FFlagCoreUiMigrateUIBloxToFoundation (val), Roact (val)
    -- upvalues: Foundation (val), ImageSetLabel (val), Images (val), normalizeFontFace (val), Checkbox (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 43
            return {
                Tokens = a1,
                Theme = {
                    IconDefault = {
                        Color = a1.Color.Content.Default.Color3,
                        Transparency = a1.Color.Content.Default.Transparency,
                    },
                    IconEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                    TextEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                    TextMuted = {
                        Color = a1.Color.Content.Muted.Color3,
                        Transparency = a1.Color.Content.Muted.Transparency,
                    },
                },
                Font = {
                    BaseSize = 1,
                    Header2 = {
                        Font = a1.Typography.TitleLarge.Font,
                        RelativeSize = a1.Typography.TitleLarge.FontSize,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 72
            -- upvalues: a1 (val), FFlagCoreUiMigrateUIBloxToFoundation (upval), Roact (upval), Foundation (upval)
            -- upvalues: ImageSetLabel (upval), Images (upval), normalizeFontFace (upval), Checkbox (upval)
            local IconDefault, TextMuted
            local BaseSize = a1_2.Font.BaseSize

            if not a1.props.actionDisabled then
                TextMuted = a1_2.Theme.TextEmphasis
                IconDefault = a1_2.Theme.IconEmphasis
            else
                TextMuted = a1_2.Theme.TextMuted
                IconDefault = a1_2.Theme.IconDefault
            end

            return Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, a1.props.height),
                    LayoutOrder = a1.props.LayoutOrder,
                },
                {
                    layout = Roact.createElement(
                        "UIListLayout",
                        {
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            Padding = UDim.new(0, 12),
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    image = if not FFlagCoreUiMigrateUIBloxToFoundation then
                        Roact.createElement(
                            ImageSetLabel,
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 1,
                                Size = UDim2.fromOffset(a1.props.height, a1.props.height),
                                Image = Images[a1.props.image],
                                ImageColor3 = IconDefault.Color,
                                ImageTransparency = IconDefault.Transparency,
                            }
                        )
                    else
                        Roact.createElement(
                            Foundation.Icon,
                            {
                                LayoutOrder = 1,
                                name = a1.props.image,
                                size = Foundation.Enums.IconSize.Medium,
                                style = {
                                    Color3 = IconDefault.Color,
                                    Transparency = IconDefault.Transparency,
                                },
                            }
                        ),
                    text = Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            Size = UDim2.new(1, -(a1.props.height + 12) * 4, 1, 0),
                            Text = a1.props.descriptionText,
                            TextColor3 = TextMuted.Color,
                            TextTransparency = TextMuted.Transparency,
                            TextSize = a1_2.Font.Header2.RelativeSize * BaseSize,
                            FontFace = normalizeFontFace(a1_2.Tokens.Typography.TitleLarge.Font),
                            TextXAlignment = Enum.TextXAlignment.Left,
                        }
                    ),
                    checkbox = Roact.createElement(
                        Checkbox,
                        {
                            label = "",
                            LayoutOrder = 3,
                            isDisabled = a1.props.actionDisabled,
                            isChecked = a1.props.checkboxSelected,
                            onActivated = a1.props.onCheckboxActivated,
                        }
                    ),
                }
            )
        end
    )
end

return v1