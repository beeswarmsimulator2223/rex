-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.LegalDisclaimer
-- Decompile time: 7.65 ms

local Parent = script:FindFirstAncestor("PhoneUpsell").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Checkbox = Foundation.Checkbox
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local LinkButton = UIBlox.App.Button.LinkButton
local useStyle = UIBlox.Core.Style.useStyle

return function(a1)
    -- Line: 31
    -- upvalues: useStyle (val), React (val), Checkbox (val), normalizeFontFace (val), LinkButton (val)
    local v1 = useStyle()
    local BaseSize = v1.Font.BaseSize
    local RelativeSize = v1.Font.CaptionHeader.RelativeSize
    local Size_150 = v1.Tokens.Size.Size_150
    local createElement = React.createElement
    local v2 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = a1.LayoutOrder,
    }
    local v3 = {
        ListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, v1.Tokens.Size.Size_150),
            }
        ),
    }
    local showLegalText = if not a1.showLegalText or not a1.showLegalTextCheckbox then
        a1.showLegalText
            and React.createElement(
                "TextLabel",
                {
                    LayoutOrder = 3,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    Text = a1.legalText,
                    TextSize = BaseSize * RelativeSize,
                    TextColor3 = v1.Theme.TextDefault.Color,
                    TextTransparency = v1.Theme.TextDefault.Transparency,
                    FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
            )
    else
        React.createElement(
            "Frame",
            {
                LayoutOrder = 3,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, Size_150),
                    }
                ),
                LegalCheckbox = React.createElement(
                    Checkbox,
                    {
                        label = "",
                        onActivated = a1.setLegalTextChecked,
                        isChecked = a1.legalTextChecked,
                    }
                ),
                LegalText = React.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        Text = a1.legalText,
                        TextSize = BaseSize * RelativeSize,
                        TextColor3 = v1.Theme.TextDefault.Color,
                        TextTransparency = v1.Theme.TextDefault.Transparency,
                        FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(1, -(26 + Size_150), 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    }
                ),
            }
        )
    v3.LegalTextContainer = showLegalText
    local showLegalButtons = a1.showLegalButtons
        and React.createElement(
            "Frame",
            {
                LayoutOrder = 4,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 5),
                    }
                ),
                TermsOfUseButton = React.createElement(
                    LinkButton,
                    {
                        layoutOrder = 5,
                        fontStyle = "CaptionBody",
                        text = a1.termsOfUse,
                        onActivated = a1.onTermsOfUseClick,
                    }
                ),
                TextButtonDivider = React.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 6,
                        BackgroundTransparency = 1,
                        Text = "-",
                        TextWrapped = true,
                        TextSize = BaseSize * RelativeSize,
                        TextColor3 = v1.Theme.TextDefault.Color,
                        TextTransparency = v1.Theme.TextDefault.Transparency,
                        FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
                        TextXAlignment = Enum.TextXAlignment.Center,
                        AutomaticSize = Enum.AutomaticSize.XY,
                    }
                ),
                PrivacyPolicyButton = React.createElement(
                    LinkButton,
                    {
                        layoutOrder = 7,
                        fontStyle = "CaptionBody",
                        text = a1.privacyPolicy,
                        onActivated = a1.onPrivacyPolicyClick,
                    }
                ),
            }
        )
    v3.LegalButtonsContainer = showLegalButtons

    return createElement("Frame", v2, v3)
end