-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.AddPhoneView
-- Decompile time: 19.39 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Checkbox = Foundation.Checkbox
local Text = Foundation.Text
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withStyle = UIBlox.Style.withStyle
local withLocalization = require(Parent.Localization).withLocalization
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local getPartialPageModalMiddleContentWidth = UIBlox.App.Dialog.Modal.getPartialPageModalMiddleContentWidth
local AuthCommon = require(Parent.AuthCommon)
local TextBoxStateWrapper = AuthCommon.Components.TextBoxStateWrapper
local PhoneNumberTextBox = AuthCommon.Components.PhoneNumberTextBox
local ScrollablePartialPageModal = AuthCommon.Components.ScrollablePartialPageModal
local u51 = if not require(Parent.SharedFlags).FFlagScrollVerificationUpsellModalContent then
    PartialPageModal
else
    ScrollablePartialPageModal
local LinkButton = UIBlox.App.Button.LinkButton
local mergeProps = require(PhoneUpsell.Utils.mergeProps)
local FFlagHomePhoneVerificationUpsellNewCopy = require(Parent.SharedFlags).FFlagHomePhoneVerificationUpsellNewCopy
local FFlagPhoneUpsellFocusNavigation = require(PhoneUpsell.Flags.FFlagPhoneUpsellFocusNavigation)
local u70 = {
    alwaysShowLegalText = false,
    requireLegalTextCheckbox = false,
    buttonKey = "Feature.VerificationUpsell.Action.Continue",
    legalTextKey = "Feature.VerificationUpsell.Description.ShortCodeLegalDisclaimerUA",
    shouldShowVerificationText = if not FFlagHomePhoneVerificationUpsellNewCopy then nil else false,
}

local function getButtonStackProps(a1, a2, a3, a4, a5, a6)
    -- Line: 92
    -- upvalues: ButtonType (val)
    -- types: a1: string, a2: function, a3: boolean, a4: string, a5: function, a6: table?
    local v1 = {
        {
            buttonType = ButtonType.PrimarySystem,
            props = {onActivated = a2, text = a1, isDisabled = a3},
        },
    }

    if a4 and a4 ~= "" then
        table.insert(
            v1,
            1,
            {
                buttonType = ButtonType.Secondary,
                props = {isDisabled = false, onActivated = a5, text = a4},
            }
        )
    end

    local v2 = {buttonHeight = 48, forcedFillDirection = Enum.FillDirection.Vertical, buttons = v1}

    if a6 then
        v2.disableRoactGamepadButtonSelection = true
        v1[#v1].props.NextSelectionUp = a6.NextSelectionUp
    end

    return v2
end

return function(a1)
    -- Line: 139
    -- upvalues: mergeProps (val), u70 (val), React (val), getPartialPageModalMiddleContentWidth (val)
    -- upvalues: FFlagHomePhoneVerificationUpsellNewCopy (val), withStyle (val), withLocalization (val), u51 (val)
    -- upvalues: getButtonStackProps (val), FFlagPhoneUpsellFocusNavigation (val), normalizeFontFace (val)
    -- upvalues: TextBoxStateWrapper (val), PhoneNumberTextBox (val), Text (val), Checkbox (val), LinkButton (val)
    -- types: a1: table
    local u4 = mergeProps(u70, a1)

    local function noOp() -- Line: 142
    end

    local u9, u10 = React.useState(false)
    local u14 = React.useRef(nil)
    local u18 = getPartialPageModalMiddleContentWidth(u4.screenSize.X)
    local u19 = {
        phoneNumberKey = "Feature.VerificationUpsell.Label.PhoneNumber",
        phonePrivacyDisclaimerKey = "Feature.VerificationUpsell.Description.PhoneNumberNeverPublic",
        termsOfUseKey = "Feature.VerificationUpsell.Action.TermsOfUse",
        privacyPolicyKey = "Feature.VerificationUpsell.Action.PrivacyPolicy",
        titleKey = u4.titleKey,
        descriptionKey = u4.descriptionKey,
        buttonKey = u4.buttonKey,
        legalTextKey = u4.legalTextKey,
    }
    u19.verificationKey = if not FFlagHomePhoneVerificationUpsellNewCopy then
        nil
    else
        "Feature.VerificationUpsell.Description.AddPhoneBody"

    if u4.extraButtonKey and u4.extraButtonKey ~= "" then
        u19.extraButtonKey = u4.extraButtonKey
    end

    return withStyle(function(a1)
        -- Line: 168
        -- upvalues: withLocalization (upval), u19 (val), u4 (val), u9 (val), React (upval), u51 (upval)
        -- upvalues: getButtonStackProps (upval), FFlagPhoneUpsellFocusNavigation (upval), u14 (val)
        -- upvalues: normalizeFontFace (upval), u18 (val), TextBoxStateWrapper (upval), PhoneNumberTextBox (upval)
        -- upvalues: noOp (val), FFlagHomePhoneVerificationUpsellNewCopy (upval), Text (upval), Checkbox (upval)
        -- upvalues: u10 (val), LinkButton (upval)
        return withLocalization(u19)(function(a1_2)
            -- Line: 169
            -- upvalues: a1 (val), u4 (upval), u9 (upval), React (upval), u51 (upval), getButtonStackProps (upval)
            -- upvalues: FFlagPhoneUpsellFocusNavigation (upval), u14 (upval), normalizeFontFace (upval), u18 (upval)
            -- upvalues: TextBoxStateWrapper (upval), PhoneNumberTextBox (upval), noOp (upval)
            -- upvalues: FFlagHomePhoneVerificationUpsellNewCopy (upval), Text (upval), Checkbox (upval), u10 (upval)
            -- upvalues: LinkButton (upval)
            local BaseSize = a1.Font.BaseSize
            local RelativeSize = a1.Font.Body.RelativeSize
            local RelativeSize_2 = a1.Font.CaptionHeader.RelativeSize
            local isDisabled = u4.isDisabled or u4.requireLegalTextCheckbox and not u9
            local v1 = false

            if u4.countryCode.prefix == "1" then
                v1 = not u4.disableLegalText
            end

            local createElement = React.createElement
            local v2 = u51
            local v3 = {title = a1_2.titleKey, screenSize = u4.screenSize}
            local v4 = if not FFlagPhoneUpsellFocusNavigation or not v1 then
                nil
            else
                {NextSelectionUp = u14}
            v3.buttonStackProps = getButtonStackProps(a1_2.buttonKey, u4.onSetPhoneNumber, isDisabled, a1_2.extraButtonKey, u4.onExtraButtonClick, v4)
            v3.onCloseClicked = u4.onClose
            v3.position = u4.isKeyboardShowing and UDim2.new(0.5, 0, 1, -u4.keyboardHeight)
                or nil
            v3.anchorPoint = u4.isKeyboardShowing and Vector2.new(0.5, 1) or nil
            local v5 = {}
            local createElement_2 = React.createElement
            local v6 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
            }
            local v7 = {
                ContentPadding = React.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 24)}
                ),
            }
            v7.ListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, 6),
                }
            )
            v7.BodyText = React.createElement(
                "TextLabel",
                {
                    LayoutOrder = 0,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    Text = a1_2.descriptionKey,
                    TextSize = BaseSize,
                    TextColor3 = a1.Theme.TextDefault.Color,
                    TextTransparency = a1.Theme.TextDefault.Transparency,
                    FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(0, u18, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
            )
            local createElement_6 = React.createElement
            local v8 = {LayoutOrder = 1, ChildClass = PhoneNumberTextBox}
            v8.ErrorState = u4.errorMessage ~= ""
            v8.ErrorText = u4.errorMessage
            v8.Size = UDim2.new(1, 0, 0, 36)
            local v9 = {
                ClearTextOnFocus = false,
                PaddingX = 12,
                CountryCode = u4.countryCode,
                SetCountryCode = u4.setCountryCode,
                Text = u4.phoneNumber,
                PlaceholderText = a1_2.phoneNumberKey,
                Font = a1.Font.Body.Font,
                TextSize = BaseSize * RelativeSize,
                TextXAlignment = Enum.TextXAlignment.Left,
                Color = a1.Theme.BackgroundUIContrast.Color,
                Transparency = a1.Theme.BackgroundUIContrast.Transparency,
                TextColor = a1.Theme.TextDefault.Color,
                PlaceholderColor = a1.Theme.UIDefault.Color,
                TextTransparency = a1.Theme.TextDefault.Transparency,
            }
            v9.TextInputTypeOverride = u4.usePhoneNumberTextType and Enum.TextInputType.Phone
                or Enum.TextInputType.Number
            v9.onChangeText = u4.onPhoneNumberTextChange
            v9.onFocused = u4.onPhoneInputFocus
            v9.onFocusLost = noOp
            v9.phoneCountryCodeSelectorCallback = u4.onCountryCodeSelectorClick
            v8.ChildProps = v9
            v7.PhoneInput = createElement_6(TextBoxStateWrapper, v8)
            local createElement_7 = React.createElement
            v8 = {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                TextWrapped = true,
                Text = a1_2.phonePrivacyDisclaimerKey,
                TextSize = BaseSize * RelativeSize_2,
                TextColor3 = a1.Theme.TextEmphasis.Color,
                TextTransparency = a1.Theme.TextEmphasis.Transparency,
                FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                TextXAlignment = Enum.TextXAlignment.Left,
                Size = UDim2.new(0, u18, 0, 24),
            }
            v7.PrivacyText = createElement_7("TextLabel", v8)
            v7.VerificationText = if not FFlagHomePhoneVerificationUpsellNewCopy
                or not u4.shouldShowVerificationText then
                nil
            else
                React.createElement(
                    Text,
                    {
                        tag = "auto-y size-full-0 text-wrap text-body-small text-align-x-left",
                        LayoutOrder = 2,
                        Text = a1_2.verificationKey,
                    }
                )
            v7.LegalTextContainer = not u4.disableLegalText
                and (if u4.requireLegalTextCheckbox then
                    React.createElement(
                        "Frame",
                        {
                            LayoutOrder = 3,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, u18, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        },
                        {
                            UIListLayout = React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    Padding = UDim.new(0, 6),
                                }
                            ),
                            LegalCheckbox = React.createElement(
                                Checkbox,
                                {label = "", onActivated = u10, isChecked = u9}
                            ),
                            LegalText = React.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    Text = a1_2.legalTextKey,
                                    TextSize = BaseSize * RelativeSize_2,
                                    TextColor3 = a1.Theme.TextDefault.Color,
                                    TextTransparency = a1.Theme.TextDefault.Transparency,
                                    FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    Size = UDim2.new(1, -32, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            ),
                        }
                    )
                else
                    if u4.alwaysShowLegalText then
                        React.createElement(
                            "TextLabel",
                            {
                                LayoutOrder = 3,
                                BackgroundTransparency = 1,
                                TextWrapped = true,
                                Text = a1_2.legalTextKey,
                                TextSize = BaseSize * RelativeSize_2,
                                TextColor3 = a1.Theme.TextDefault.Color,
                                TextTransparency = a1.Theme.TextDefault.Transparency,
                                FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                                TextXAlignment = Enum.TextXAlignment.Left,
                                Size = UDim2.new(0, u18, 0, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                            }
                        )
                    else
                        if u4.countryCode.prefix ~= "1" then
                            nil
                        else
                            React.createElement(
                                "TextLabel",
                                {
                                    LayoutOrder = 3,
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    Text = a1_2.legalTextKey,
                                    TextSize = BaseSize * RelativeSize_2,
                                    TextColor3 = a1.Theme.TextDefault.Color,
                                    TextTransparency = a1.Theme.TextDefault.Transparency,
                                    FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    Size = UDim2.new(0, u18, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            ))
            local v10 = false

            if u4.countryCode.prefix == "1" then
                v10 = not u4.disableLegalText

                if v10 then
                    local createElement_14 = React.createElement
                    v8 = {
                        LayoutOrder = 4,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    }
                    v9 = {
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
                    }
                    local createElement_16 = React.createElement
                    local v11 = {
                        layoutOrder = 5,
                        fontStyle = "CaptionBody",
                        text = a1_2.termsOfUseKey,
                        onActivated = u4.onTermsOfUseClick,
                        size = UDim2.fromScale(0.2, 0.2),
                        buttonRef = if not FFlagPhoneUpsellFocusNavigation then nil else u14,
                    }
                    v9.TermsOfUseButton = createElement_16(LinkButton, v11)
                    v9.TextButtonDivider = React.createElement(
                        "TextLabel",
                        {
                            LayoutOrder = 6,
                            BackgroundTransparency = 1,
                            Text = "-",
                            TextWrapped = true,
                            TextSize = BaseSize * RelativeSize_2,
                            TextColor3 = a1.Theme.TextDefault.Color,
                            TextTransparency = a1.Theme.TextDefault.Transparency,
                            FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                            TextXAlignment = Enum.TextXAlignment.Center,
                            AutomaticSize = Enum.AutomaticSize.XY,
                        }
                    )
                    v9.PrivacyPolicyButton = React.createElement(
                        LinkButton,
                        {
                            layoutOrder = 7,
                            fontStyle = "CaptionBody",
                            text = a1_2.privacyPolicyKey,
                            onActivated = u4.onPrivacyPolicyClick,
                        }
                    )
                    v10 = createElement_14("Frame", v8, v9)
                end
            end

            v7.LegalButtonsContainer = v10
            v5.Middle = createElement_2("Frame", v6, v7)

            return createElement(v2, v3, v5)
        end)
    end)
end