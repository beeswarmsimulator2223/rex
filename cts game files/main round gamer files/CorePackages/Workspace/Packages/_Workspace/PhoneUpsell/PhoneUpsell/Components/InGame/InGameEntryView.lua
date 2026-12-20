-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.InGame.InGameEntryView
-- Decompile time: 11.60 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Checkbox = Foundation.Checkbox
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local mergeProps = require(PhoneUpsell.Utils.mergeProps)
local LinkButton = UIBlox.App.Button.LinkButton
local GetFFlagDisablePVUpsellDataConsent = (require(Parent.SharedFlags)).GetFFlagDisablePVUpsellDataConsent

local function noOp() -- Line: 52
end

local u46 = {
    isButtonDisabled = false,
    isExtraButtonDisabled = false,
    alwaysShowLegalText = false,
    requireLegalTextCheckbox = false,
    legalTextKey = "Feature.VerificationUpsell.Description.ShortCodeLegalDisclaimerUA",
    prefix = "1",
    onClose = noOp,
    onExtraButtonClick = noOp,
}

local function getButtonStackProps(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 65
    -- upvalues: ButtonType (val)
    -- types: a1: string, a2: number, a3: function, a4: boolean, a5: string, a6: function, a7: boolean
    local v1 = {
        {
            buttonType = ButtonType.PrimarySystem,
            props = {onActivated = a3, text = a1, isDisabled = a4},
        },
    }

    if a5 and a5 ~= "" then
        table.insert(
            v1,
            1,
            {
                buttonType = ButtonType.Secondary,
                props = {onActivated = a6, text = a5, isDisabled = a7},
            }
        )
    end

    return {buttonHeight = a2, buttons = v1}
end

return function(a1)
    -- Line: 101
    -- upvalues: mergeProps (val), u46 (val), React (val), useStyle (val), useLocalization (val), InteractiveAlert (val)
    -- upvalues: getButtonStackProps (val), normalizeFontFace (val), GetFFlagDisablePVUpsellDataConsent (val)
    -- upvalues: Checkbox (val), LinkButton (val)
    -- types: a1: table
    local u4 = mergeProps(u46, a1)
    local u8, u9 = React.useState(false)
    local v1 = {
        phoneNumberKey = "Feature.VerificationUpsell.Label.PhoneNumber",
        phonePrivacyDisclaimerKey = "Feature.VerificationUpsell.Description.PhoneNumberNeverPublic",
        termsOfUseKey = "Feature.VerificationUpsell.Action.TermsOfUse",
        privacyPolicyKey = "Feature.VerificationUpsell.Action.PrivacyPolicy",
        titleKey = u4.titleKey,
        descriptionKey = u4.descriptionKey,
        buttonKey = u4.buttonKey,
        legalTextKey = u4.legalTextKey,
    }

    if u4.extraButtonKey and u4.extraButtonKey ~= "" then
        v1.extraButtonKey = u4.extraButtonKey
    end

    local u19 = useStyle()
    local BaseSize = u19.Font.BaseSize
    local RelativeSize = u19.Font.CaptionHeader.RelativeSize
    local Size_150 = u19.Tokens.Size.Size_150
    local u31 = useLocalization(v1)
    u31.legalTextKey = u31.legalTextKey:gsub("{buttonText}", u31.buttonKey)

    return React.createElement(
        InteractiveAlert,
        {
            title = u31.titleKey,
            screenSize = u4.screenSize,
            buttonStackInfo = getButtonStackProps(u31.buttonKey, u19.Tokens.Size.Size_1200, u4.onButtonClick, u4.isButtonDisabled, u31.extraButtonKey, u4.onExtraButtonClick, u4.isExtraButtonDisabled),
            onCloseClicked = u4.onClose,
            middleContent = function()
                -- Line: 140
                -- upvalues: React (upval), u31 (val), BaseSize (val), u19 (val), normalizeFontFace (upval)
                return React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        Size = UDim2.new(1, 0, 0, 0),
                    },
                    {
                        BodyText = React.createElement(
                            "TextLabel",
                            {
                                LayoutOrder = 0,
                                BackgroundTransparency = 1,
                                TextWrapped = true,
                                RichText = true,
                                Text = u31.descriptionKey,
                                TextSize = BaseSize,
                                TextColor3 = u19.Theme.TextDefault.Color,
                                TextTransparency = u19.Theme.TextDefault.Transparency,
                                FontFace = normalizeFontFace(u19.Tokens.Typography.BodyLarge.Font),
                                TextXAlignment = Enum.TextXAlignment.Left,
                                Size = UDim2.new(1, 0, 0, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                            }
                        ),
                    }
                )
            end,
            footerContent = if GetFFlagDisablePVUpsellDataConsent() then
                function() -- Line: 268
                    return nil
                end
            else
                function()
                    -- Line: 163
                    -- upvalues: React (upval), u19 (val), u4 (val), Size_150 (val), Checkbox (upval), u9 (val)
                    -- upvalues: u8 (val), u31 (val), BaseSize (val), RelativeSize (val), normalizeFontFace (upval)
                    -- upvalues: LinkButton (upval)
                    local v1
                    local createElement = React.createElement
                    local v2 = {
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        Size = UDim2.new(1, 0, 0, 0),
                    }
                    local v3 = {
                        ContentPadding = React.createElement(
                            "UIPadding",
                            {
                                PaddingTop = UDim.new(0, u19.Tokens.Size.Size_300),
                            }
                        ),
                    }
                    v3.ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            Padding = UDim.new(0, u19.Tokens.Size.Size_150),
                        }
                    )

                    if u4.requireLegalTextCheckbox then
                        v1 = React.createElement(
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
                                    {label = "", onActivated = u9, isChecked = u8}
                                ),
                                LegalText = React.createElement(
                                    "TextLabel",
                                    {
                                        BackgroundTransparency = 1,
                                        TextWrapped = true,
                                        Text = u31.legalTextKey,
                                        TextSize = BaseSize * RelativeSize,
                                        TextColor3 = u19.Theme.TextDefault.Color,
                                        TextTransparency = u19.Theme.TextDefault.Transparency,
                                        FontFace = normalizeFontFace(u19.Tokens.Typography.BodyLarge.Font),
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        Size = UDim2.new(1, -(26 + Size_150), 0, 0),
                                        AutomaticSize = Enum.AutomaticSize.Y,
                                    }
                                ),
                            }
                        )
                    elseif u4.alwaysShowLegalText then
                        v1 = React.createElement(
                            "TextLabel",
                            {
                                LayoutOrder = 3,
                                BackgroundTransparency = 1,
                                TextWrapped = true,
                                Text = u31.legalTextKey,
                                TextSize = BaseSize * RelativeSize,
                                TextColor3 = u19.Theme.TextDefault.Color,
                                TextTransparency = u19.Theme.TextDefault.Transparency,
                                FontFace = normalizeFontFace(u19.Tokens.Typography.BodyLarge.Font),
                                TextXAlignment = Enum.TextXAlignment.Left,
                                Size = UDim2.new(1, 0, 0, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                            }
                        )
                    else
                        v1 = false

                        if u4.countryCode.prefix == "1" then
                            v1 = React.createElement(
                                "TextLabel",
                                {
                                    LayoutOrder = 3,
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    Text = u31.legalTextKey,
                                    TextSize = BaseSize * RelativeSize,
                                    TextColor3 = u19.Theme.TextDefault.Color,
                                    TextTransparency = u19.Theme.TextDefault.Transparency,
                                    FontFace = normalizeFontFace(u19.Tokens.Typography.BodyLarge.Font),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            )
                        end
                    end

                    v3.LegalTextContainer = v1
                    v1 = false

                    if u4.countryCode.prefix == "1" then
                        v1 = React.createElement(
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
                                        text = u31.termsOfUseKey,
                                        onActivated = u4.onTermsOfUseClick,
                                        size = UDim2.fromScale(0.2, 0.2),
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
                                        TextColor3 = u19.Theme.TextDefault.Color,
                                        TextTransparency = u19.Theme.TextDefault.Transparency,
                                        FontFace = normalizeFontFace(u19.Tokens.Typography.BodyLarge.Font),
                                        TextXAlignment = Enum.TextXAlignment.Center,
                                        AutomaticSize = Enum.AutomaticSize.XY,
                                    }
                                ),
                                PrivacyPolicyButton = React.createElement(
                                    LinkButton,
                                    {
                                        layoutOrder = 7,
                                        fontStyle = "CaptionBody",
                                        text = u31.privacyPolicyKey,
                                        onActivated = u4.onPrivacyPolicyClick,
                                    }
                                ),
                            }
                        )
                    end

                    v3.LegalButtonsContainer = v1

                    return createElement("Frame", v2, v3)
                end,
        }
    )
end