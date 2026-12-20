-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.InGame.InGameVerifyPhoneView
-- Decompile time: 9.10 ms

local Parent = script:FindFirstAncestor("PhoneUpsell").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextField = UIBlox.App.Input.TextField
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local GetFFlagAddMorePhoneUpsellEvents = (require(Parent.SharedFlags)).GetFFlagAddMorePhoneUpsellEvents

local function getButtonStackProps(a1, a2, a3, a4, a5)
    -- Line: 37
    -- upvalues: ButtonType (val)
    -- types: a1: string, a2: function, a3: boolean, a4: string?, a5: function?
    local v1 = {
        {
            buttonType = ButtonType.Secondary,
            props = {onActivated = a2, text = a1, isDisabled = a3},
        },
    }

    if a5 and a4 and a4 ~= "" then
        table.insert(
            v1,
            1,
            {
                buttonType = ButtonType.Secondary,
                props = {isDisabled = false, onActivated = a5, text = a4},
            }
        )
    end

    return {buttonHeight = 48, forcedFillDirection = Enum.FillDirection.Horizontal, buttons = v1}
end

return function(a1)
    -- Line: 74
    -- upvalues: useStyle (val), useLocalization (val), React (val), InteractiveAlert (val), getButtonStackProps (val)
    -- upvalues: TextField (val), GetFFlagAddMorePhoneUpsellEvents (val), normalizeFontFace (val)
    -- types: a1: table
    local u2 = useStyle()
    local Tokens = u2.Tokens
    local v1 = {
        titleKey = "Feature.VerificationUpsell.Heading.VerifyYourPhone",
        verificationCodeKey = "Feature.VerificationUpsell.Heading.VerificationCode",
        placeholderKey = "Feature.VerificationUpsell.Label.SixDigitCode",
        descriptionKey = "Feature.VerificationUpsell.Label.EnterCode",
        buttonKey = "Feature.VerificationUpsell.Action.ResendCode",
        buttonDisabledKey = "Feature.VerificationUpsell.Action.CodeResent",
        changePhoneNumberKey = "Feature.VerificationUpsell.Action.ChangePhoneNumber",
        editPhoneDescriptionKey = "Feature.VerificationUpsell.Action.EditPhoneNumber",
    }

    if a1.extraButtonKey and a1.extraButtonKey ~= "" then
        v1.extraButtonKey = a1.extraButtonKey
    end

    local u11 = useLocalization(v1)
    local v2, u16 = React.useState(0)
    local v3 = v2 ~= 0

    local function getBodyText(a1_2) -- Line: 99; upvalues: a1 (val); types: a1_2: string
        return a1_2:gsub("{phoneNumber}", "+" .. a1.prefix .. a1.phoneNumber)
    end

    local buttonKey = if not v3 then
        u11.buttonKey
    else
        u11.buttonDisabledKey .. " (" .. v2 .. ")"
    local errorMessage = a1.errorMessage

    if errorMessage then
        errorMessage = a1.errorMessage ~= ""
    end

    local createElement = React.createElement
    local v4 = {
        title = u11.titleKey,
        screenSize = a1.screenSize,
        buttonStackInfo = getButtonStackProps(
            buttonKey,
            function() -- Line: 103; upvalues: a1 (val), u16 (val)
                local countDown
                a1.onResendPhoneCode()
                u16(10)

                local u7 = tick()

                function countDown() -- Line: 108; upvalues: u7 (val), u16 (upval), countDown (val)
                    local v1 = 10 - (tick() - u7)

                    if not (v1 > 0) then
                        u16(0)
                        return
                    end

                    u16((math.ceil(v1)))
                    task.delay(1, countDown)
                end

                local v1 = 10 - (tick() - u7)

                if not (v1 > 0) then
                    u16(0)
                    return
                end

                u16((math.ceil(v1)))
                task.delay(1, countDown)
            end,
            v3,
            u11.editPhoneDescriptionKey,
            a1.onExtraButtonClick
        ),
        onCloseClicked = a1.onClose,
    }
    v4.position = a1.isKeyboardShowing and UDim2.new(0.5, 0, 1, -a1.keyboardHeight) or nil
    v4.anchorPoint = a1.isKeyboardShowing and Vector2.new(0.5, 1) or nil

    function v4.middleContent()
        -- Line: 141
        -- upvalues: React (upval), Tokens (val), TextField (upval), a1 (val), errorMessage (val)
        -- upvalues: GetFFlagAddMorePhoneUpsellEvents (upval), normalizeFontFace (upval), u2 (val), u11 (val)
        local createElement = React.createElement
        local v1 = {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
        }
        local v2 = {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0, Tokens.Size.Size_200),
                }
            ),
        }
        local createElement_3 = React.createElement
        local v3 = {
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        local v4 = {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0, Tokens.Size.Size_200),
                }
            ),
        }
        local createElement_5 = React.createElement
        local v5 = {
            placeholder = "",
            required = true,
            LayoutOrder = 1,
            text = a1.code,
            onChange = function(a1_2) -- Line: 167; upvalues: a1 (upval)
                a1.onCodeTextChange({Text = a1_2})
            end,
            width = UDim.new(1, 0),
            error = errorMessage,
            textInputType = if not a1.useOTPInputType then
                Enum.TextInputType.Number
            else
                Enum.TextInputType.OneTimePassword,
            onFocusGained = if not GetFFlagAddMorePhoneUpsellEvents() then nil else a1.onCodeInputFocus,
        }
        v4.TextBox = createElement_5(TextField, v5)
        v4.ErrorText = errorMessage
            and React.createElement(
                "TextLabel",
                {
                    TextTransparency = 0,
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Text = a1.errorMessage,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextColor3 = Tokens.Color.System.Alert.Color3,
                    FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font),
                    TextSize = u2.Font.BaseSize * u2.Font.CaptionSmall.RelativeSize,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
            )
        v2[1] = (createElement_3("Frame", v3, v4))
        v2.BodyText = React.createElement(
            "TextLabel",
            {
                LayoutOrder = 3,
                BackgroundTransparency = 1,
                TextWrapped = true,
                Text = u11.descriptionKey:gsub("{phoneNumber}", "+" .. a1.prefix .. a1.phoneNumber),
                TextSize = u2.Font.BaseSize * u2.Font.CaptionHeader.RelativeSize,
                TextColor3 = u2.Theme.TextDefault.Color,
                TextTransparency = u2.Theme.TextDefault.Transparency,
                FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font),
                TextXAlignment = Enum.TextXAlignment.Left,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
            }
        )

        return createElement("Frame", v1, v2)
    end

    return createElement(InteractiveAlert, v4)
end