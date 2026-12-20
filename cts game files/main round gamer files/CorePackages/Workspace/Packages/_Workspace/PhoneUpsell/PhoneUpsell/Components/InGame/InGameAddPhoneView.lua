-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.InGame.InGameAddPhoneView
-- Decompile time: 18.46 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local UserInputService = game:GetService("UserInputService")
local Parent = PhoneUpsell.Parent
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local AuthCommon = require(Parent.AuthCommon)
local Style = require(Parent.Style)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local mergeProps = require(PhoneUpsell.Utils.mergeProps)
local TextField = UIBlox.App.Input.TextField
local CountryCodeButton = require(PhoneUpsell.Components.InGame.CountryCodeButton)
local CountryCodeDropdownContainer = AuthCommon.Components.InGame.CountryCodeDropdownContainer
local useExternalEvent = require(Parent.RoactUtils).Hooks.useExternalEvent
local GetFFlagAddMorePhoneUpsellEvents = require(Parent.SharedFlags).GetFFlagAddMorePhoneUpsellEvents
local FFlagInExperienceAddPhoneViewNewCopy = require(Parent.SharedFlags).FFlagInExperienceAddPhoneViewNewCopy
local u78 = Vector2.new(10000, 10000)
local u79 = {
    alwaysShowLegalText = false,
    requireLegalTextCheckbox = false,
    legalTextKey = "Feature.VerificationUpsell.Description.ShortCodeLegalDisclaimerUA",
    prefix = "1",
    buttonKey = if not FFlagInExperienceAddPhoneViewNewCopy then
        "Feature.VerificationUpsell.Action.Next"
    else
        "Feature.AccountSettings.Action.Verify",
}

local function getButtonStackProps(a1, a2, a3, a4, a5)
    -- Line: 72
    -- upvalues: ButtonType (val)
    -- types: a1: string, a2: function, a3: boolean, a4: string, a5: function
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

    return {buttonHeight = 48, buttons = v1}
end

return function(a1)
    -- Line: 107
    -- upvalues: mergeProps (val), u79 (val), FFlagInExperienceAddPhoneViewNewCopy (val), useStyle (val)
    -- upvalues: useLocalization (val), React (val), Style (val), u78 (val), useExternalEvent (val)
    -- upvalues: UserInputService (val), Roact (val), CountryCodeButton (val), GetFFlagAddMorePhoneUpsellEvents (val)
    -- upvalues: TextField (val), normalizeFontFace (val), InteractiveAlert (val), getButtonStackProps (val)
    -- upvalues: CountryCodeDropdownContainer (val)
    -- types: a1: table
    local u4 = mergeProps(u79, a1)
    local v1 = if not FFlagInExperienceAddPhoneViewNewCopy then
        {
            phoneNumberKey = "Feature.VerificationUpsell.Label.PhoneNumber",
            disclaimerKey = "Feature.VerificationUpsell.Description.VerificationCodeSmsFeesMayApply",
            termsOfUseKey = "Feature.VerificationUpsell.Action.TermsOfUse",
            privacyPolicyKey = "Feature.VerificationUpsell.Action.PrivacyPolicy",
            titleKey = u4.titleKey,
            descriptionKey = u4.descriptionKey,
            buttonKey = u4.buttonKey,
            legalTextKey = u4.legalTextKey,
        }
    else
        {
            phoneNumberKey = "Feature.VerificationUpsell.Label.PhoneNumber",
            disclaimerKey = "Feature.VerificationUpsell.Description.VerificationCodeSmsFeesMayApply",
            termsOfUseKey = "Feature.VerificationUpsell.Action.TermsOfUse",
            privacyPolicyKey = "Feature.VerificationUpsell.Action.PrivacyPolicy",
            subtitleKey = "Feature.AccountSettings.Description.AddPhoneNumber",
            phonePrivacyDisclaimerKey = "Feature.AccountSettings.Description.NotShownPublicly",
            titleKey = u4.titleKey,
            descriptionKey = u4.descriptionKey,
            buttonKey = u4.buttonKey,
            legalTextKey = u4.legalTextKey,
        }

    if u4.extraButtonKey and u4.extraButtonKey ~= "" then
        v1.extraButtonKey = u4.extraButtonKey
    end

    local u22 = useStyle()
    local Tokens = u22.Tokens
    local BodyLarge = Tokens.Typography.BodyLarge
    local Font = BodyLarge.Font
    local FontSize = BodyLarge.FontSize
    local u31 = useLocalization(v1)
    local BaseSize = u22.Font.BaseSize
    local RelativeSize = u22.Font.CaptionHeader.RelativeSize
    local isDisabled = u4.isDisabled
    local Small = Tokens.Gap.Small
    local Size_1200 = Tokens.Size.Size_1200
    local prefix = u4.countryCode.prefix
    local u48, u49 = React.useState(false)
    local u61 = math.max((Style.GetTextSize(prefix, FontSize, Font, u78)).X + 24, Size_1200)
    local u65, u66 = React.useState(300)

    local function v2(a1) -- Line: 158; upvalues: u66 (val)
        u66(a1.AbsoluteSize.X)
    end

    local v3 = React.useRef(nil)
    local v4 = React.useRef(nil)
    local v5 = React.useRef(nil)
    local AbsolutePosition_2 = Vector2.new(0, 0)
    local AbsolutePosition_3 = Vector2.new(0, 0)
    local AbsolutePosition = Vector2.new(0, 0)

    if v3.current then
        AbsolutePosition_2 = v3.current.AbsolutePosition
    end

    if v4.current then
        AbsolutePosition_3 = v4.current.AbsolutePosition
    end

    if v5.current then
        AbsolutePosition = v5.current.AbsolutePosition
    end

    local u132 = math.min(u4.screenSize.Y - (AbsolutePosition_2.Y + Size_1200 + Small - AbsolutePosition_3.Y) - Small, 400)
    local v6 = {u48, AbsolutePosition, u65, u61, Size_1200}

    useExternalEvent(
        UserInputService.InputBegan,
        (React.useCallback(
            function(a1)
                -- Line: 188
                -- upvalues: Size_1200 (val), Small (val), AbsolutePosition (ref), u65 (val), u132 (ref), u61 (val)
                -- upvalues: u48 (val), u49 (val)
                local v1 = Size_1200 + Small
                local v2 = false
                local X = a1.Position.X

                if AbsolutePosition.X < X then
                    v2 = false

                    if a1.Position.X < AbsolutePosition.X + u65 then
                        v2 = false
                        local Y = a1.Position.Y

                        if AbsolutePosition.Y + v1 < Y then
                            v2 = a1.Position.Y < AbsolutePosition.Y + v1 + u132
                        end
                    end
                end

                local v3 = false
                local X_2 = a1.Position.X

                if AbsolutePosition.X < X_2 then
                    v3 = false

                    if a1.Position.X < AbsolutePosition.X + u61 then
                        v3 = false
                        local Y_3 = a1.Position.Y

                        if AbsolutePosition.Y < Y_3 then
                            v3 = a1.Position.Y < AbsolutePosition.Y + Size_1200
                        end
                    end
                end

                if u48 and not v2 and not v3 then
                    u49(false)
                end
            end,
            v6
        ))
    )

    local errorMessage = u4.errorMessage and u4.errorMessage ~= ""
    local u359 = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            [Roact.Ref] = v3,
        },
        {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, Tokens.Size.Size_200),
                }
            ),
            PhoneInputContainer = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 0,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, Small),
                        }
                    ),
                    CountryCodeButton = React.createElement(
                        CountryCodeButton,
                        {
                            layoutOrder = 1,
                            countryPrefix = "+" .. prefix,
                            onButtonClick = function()
                                -- Line: 241
                                -- upvalues: u49 (val), u48 (val), GetFFlagAddMorePhoneUpsellEvents (upval), u4 (val)
                                u49(not u48)

                                if GetFFlagAddMorePhoneUpsellEvents then
                                    u4.onCountryCodeSelectorClick()
                                end
                            end,
                            size = UDim2.new(0, u61, 0, Tokens.Size.Size_1200),
                            font = Font,
                            textSize = FontSize,
                            forwardRef = v5,
                            error = errorMessage,
                        }
                    ),
                    PhoneInputBox = React.createElement(
                        TextField,
                        {
                            placeholder = "",
                            required = true,
                            LayoutOrder = 2,
                            text = u4.phoneNumber,
                            onChange = function(a1) -- Line: 258; upvalues: u4 (val); types: a1: string
                                u4.onPhoneNumberTextChange({Text = a1})
                            end,
                            width = UDim.new(1, -(u61 + Small)),
                            error = errorMessage,
                            textInputType = if not u4.usePhoneNumberTextType then
                                Enum.TextInputType.Number
                            else
                                Enum.TextInputType.Phone,
                            onFocusGained = if not GetFFlagAddMorePhoneUpsellEvents() then nil else u4.onPhoneInputFocus,
                        }
                    ),
                }
            ),
            ErrorText = errorMessage
                and React.createElement(
                    "TextLabel",
                    {
                        TextTransparency = 0,
                        TextWrapped = true,
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Text = u4.errorMessage,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        TextColor3 = Tokens.Color.System.Alert.Color3,
                        FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font),
                        TextSize = BaseSize * u22.Font.CaptionSmall.RelativeSize,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    }
                ),
        }
    )
    local createElement_8 = React.createElement
    local v7 = {
        screenSize = u4.screenSize,
        buttonStackInfo = getButtonStackProps(u31.buttonKey, u4.onSetPhoneNumber, isDisabled, u31.extraButtonKey, u4.onExtraButtonClick),
    }
    local v8 = u4.isKeyboardShowing and UDim2.new(0.5, 0, 1, -u4.keyboardHeight)
        or UDim2.fromScale(0.5, 0.5)
    v7.position = v8
    v7.anchorPoint = u4.isKeyboardShowing and Vector2.new(0.5, 1) or nil
    v7.title = u31.titleKey
    v7.onAbsoluteSizeChanged = v2
    v7.onCloseClicked = u4.onClose
    v7.middleContent = if not FFlagInExperienceAddPhoneViewNewCopy then
        function()
            -- Line: 361
            -- upvalues: React (upval), Tokens (val), u359 (val), u31 (val), BaseSize (val), RelativeSize (val)
            -- upvalues: u22 (val), normalizeFontFace (upval)
            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                },
                {
                    AddPhoneViewFrame = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, 0),
                        },
                        {
                            ListLayout = React.createElement(
                                "UIListLayout",
                                {
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    Padding = UDim.new(0, Tokens.Size.Size_200),
                                }
                            ),
                            PhoneInput = u359,
                            PrivacyText = React.createElement(
                                "TextLabel",
                                {
                                    LayoutOrder = 2,
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    Text = u31.disclaimerKey,
                                    TextSize = BaseSize * RelativeSize,
                                    TextColor3 = u22.Theme.TextEmphasis.Color,
                                    TextTransparency = u22.Theme.TextEmphasis.Transparency,
                                    FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            ),
                        }
                    ),
                }
            )
        end
    else
        function()
            -- Line: 302
            -- upvalues: React (upval), Tokens (val), u31 (val), BaseSize (val), u22 (val), normalizeFontFace (upval)
            -- upvalues: u359 (val), RelativeSize (val)
            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                },
                {
                    AddPhoneViewFrame = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, 0),
                        },
                        {
                            ListLayout = React.createElement(
                                "UIListLayout",
                                {
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    Padding = UDim.new(0, Tokens.Size.Size_200),
                                }
                            ),
                            SubtitleText = React.createElement(
                                "TextLabel",
                                {
                                    LayoutOrder = -1,
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    Text = u31.subtitleKey,
                                    TextSize = BaseSize,
                                    TextColor3 = u22.Theme.TextEmphasis.Color,
                                    TextTransparency = u22.Theme.TextEmphasis.Transparency,
                                    FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            ),
                            PhoneInput = u359,
                            PhonePrivacyText = React.createElement(
                                "TextLabel",
                                {
                                    LayoutOrder = 2,
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    Text = u31.phonePrivacyDisclaimerKey,
                                    TextSize = BaseSize * RelativeSize,
                                    TextColor3 = u22.Theme.TextEmphasis.Color,
                                    TextTransparency = u22.Theme.TextEmphasis.Transparency,
                                    FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            ),
                            PrivacyText = React.createElement(
                                "TextLabel",
                                {
                                    LayoutOrder = 3,
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    Text = u31.disclaimerKey,
                                    TextSize = BaseSize * RelativeSize,
                                    TextColor3 = u22.Theme.TextEmphasis.Color,
                                    TextTransparency = u22.Theme.TextEmphasis.Transparency,
                                    FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font),
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            ),
                        }
                    ),
                }
            )
        end

    return (React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            BorderSizePixel = 0,
            [Roact.Ref] = v4,
        },
        {
            AddPhoneView = createElement_8(InteractiveAlert, v7),
            CountryCodeSelectorFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(0, u65 - 24, 0, 0),
                    Position = UDim2.new(0, AbsolutePosition_2.X - AbsolutePosition_3.X, 0, AbsolutePosition_2.Y + Size_1200 + Small - AbsolutePosition_3.Y),
                },
                {
                    CountryCodeDropdown = React.createElement(
                        CountryCodeDropdownContainer,
                        {
                            dropdownVisible = u48,
                            position = UDim2.new(0, 0, 0, 0),
                            maxHeight = u132,
                            onCountryCodeSelected = function(a1) -- Line: 420; upvalues: u4 (val), u49 (val)
                                u4.setCountryCode(a1)
                                u49(false)
                            end,
                        }
                    ),
                }
            ),
        }
    ))
end