-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.VerifyPhoneView
-- Decompile time: 9.03 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local AuthCommon = require(Parent.AuthCommon)
local TextInputBoxWithBorder = AuthCommon.Components.TextInputBoxWithBorder
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local getPartialPageModalMiddleContentWidth = UIBlox.App.Dialog.Modal.getPartialPageModalMiddleContentWidth
local ScrollablePartialPageModal = AuthCommon.Components.ScrollablePartialPageModal
local u49 = if not require(Parent.SharedFlags).FFlagScrollVerificationUpsellModalContent then
    PartialPageModal
else
    ScrollablePartialPageModal
local LinkButton = UIBlox.App.Button.LinkButton
local GetFFlagDisableVerifyPhoneViewOnSuccess = require(PhoneUpsell.Flags.GetFFlagDisableVerifyPhoneViewOnSuccess)

return function(a1)
    -- Line: 49
    -- upvalues: useStyle (val), useLocalization (val), React (val), ButtonType (val)
    -- upvalues: GetFFlagDisableVerifyPhoneViewOnSuccess (val), getPartialPageModalMiddleContentWidth (val), u49 (val)
    -- upvalues: normalizeFontFace (val), TextInputBoxWithBorder (val), LinkButton (val)
    -- types: a1: table
    local v1 = useStyle()
    local v2 = {
        titleKey = "Feature.VerificationUpsell.Heading.VerifyYourPhone",
        verificationCodeKey = "Feature.VerificationUpsell.Heading.VerificationCode",
        placeholderKey = "Feature.VerificationUpsell.Label.SixDigitCode",
        descriptionKey = "Feature.VerificationUpsell.Label.EnterCode",
        buttonKey = "Feature.VerificationUpsell.Action.ResendCode",
        buttonDisabledKey = "Feature.VerificationUpsell.Action.CodeResent",
        changePhoneNumberKey = "Feature.VerificationUpsell.Action.ChangePhoneNumber",
    }

    if a1.extraButtonKey and a1.extraButtonKey ~= "" then
        v2.extraButtonKey = a1.extraButtonKey
    end

    local v3 = useLocalization(v2)
    local u14, u15 = React.useState(false)
    local u19, u20 = React.useState(0)

    local function getButtonStackProps(a1_2, a2, a3, a4, a5, a6)
        -- Line: 69
        -- upvalues: u15 (val), u20 (val), u14 (val), u19 (val), ButtonType (upval)
        -- upvalues: GetFFlagDisableVerifyPhoneViewOnSuccess (upval), a1 (val)
        -- types: a1_2: string, a2: string, a3: number, a4: function, a5: string?, a6: function?
        local function getButtonText() -- Line: 98; upvalues: u14 (upval), a2 (val), u19 (upval), a1_2 (val)
            if u14 then
                return a2 .. " (" .. u19 .. ")"
            end

            return a1_2
        end

        local v1 = {}
        local v2 = {buttonType = ButtonType.PrimarySystem}
        local v3 = {
            onActivated = function() -- Line: 77; upvalues: a4 (val), u15 (upval), u20 (upval), a3 (val)
                local countDown
                a4()
                u15(true)
                u20(a3)

                local u9 = tick()

                function countDown()
                    -- Line: 83
                    -- upvalues: u9 (val), a3 (upval), u20 (upval), countDown (val), u15 (upval)
                    local v1 = tick() - u9
                    local v2 = a3 - v1

                    if v2 > 0 then
                        u20((math.round(v2)))
                        task.delay(1, countDown)

                        return
                    end

                    u20(0)
                    u15(false)
                end

                countDown()
            end,
        }
        local v4 = if not u14 then a1_2 else a2 .. " (" .. u19 .. ")"
        v3.text = v4
        v3.isDisabled = u14 or GetFFlagDisableVerifyPhoneViewOnSuccess() and a1.isDisabled
        v2.props = v3
        v1[1] = v2

        if a6 and a5 and a5 ~= "" then
            local v5 = {buttonType = ButtonType.Secondary}
            local v6 = {onActivated = a6, text = a5}
            local isDisabled_2 = GetFFlagDisableVerifyPhoneViewOnSuccess() and a1.isDisabled
            v6.isDisabled = isDisabled_2
            v5.props = v6

            table.insert(v1, 1, v5)
        end

        return {
            buttonHeight = 48,
            forcedFillDirection = Enum.FillDirection.Vertical,
            buttons = v1,
        }
    end

    local function getBodyText(a1_2) -- Line: 137; upvalues: a1 (val); types: a1_2: string
        return a1_2:gsub("{phoneNumber}", "+" .. a1.prefix .. a1.phoneNumber)
    end

    local v4 = getPartialPageModalMiddleContentWidth(a1.screenSize.X)
    local createElement = React.createElement
    local v5 = {
        title = v3.titleKey,
        screenSize = a1.screenSize,
        buttonStackProps = getButtonStackProps(v3.buttonKey, v3.buttonDisabledKey, 10, a1.onResendPhoneCode, v3.extraButtonKey, a1.onExtraButtonClick),
        onCloseClicked = a1.onClose,
    }
    v5.position = a1.isKeyboardShowing and UDim2.new(0.5, 0, 1, -a1.keyboardHeight) or nil
    v5.anchorPoint = a1.isKeyboardShowing and Vector2.new(0.5, 1) or nil
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v8 = {
        ContentPadding = React.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, 24), PaddingBottom = UDim.new(0, 24)}
        ),
    }
    v8.ListLayout = React.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            Padding = UDim.new(0, 12),
        }
    )
    v8.BodyText = React.createElement(
        "TextLabel",
        {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            TextWrapped = true,
            Text = v3.descriptionKey:gsub("{phoneNumber}", "+" .. a1.prefix .. a1.phoneNumber),
            TextSize = v1.Font.BaseSize,
            TextColor3 = v1.Theme.TextDefault.Color,
            TextTransparency = v1.Theme.TextDefault.Transparency,
            FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
            TextXAlignment = Enum.TextXAlignment.Left,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(0, v4, 0, 0),
        }
    )
    local createElement_6 = React.createElement
    local v9 = {textInputHeight = 36, layoutOrder = 2, maxLength = 6, text = a1.code}
    v9.textInputType = a1.useOTPInputType and Enum.TextInputType.OneTimePassword
        or Enum.TextInputType.Number
    v9.placeholderText = v3.placeholderKey
    v9.errorText = a1.errorMessage
    v9.onChangeTextCallback = a1.onCodeTextChange
    v9.Size = UDim2.new(1, 0, 0, 0)
    v9.onFocused = a1.onCodeInputFocus
    v8.TextBox = createElement_6(TextInputBoxWithBorder, v9)
    v8.ChangePhoneButton = React.createElement(
        LinkButton,
        {
            layoutOrder = 3,
            fontStyle = "CaptionBody",
            minPaddingX = 0,
            minPaddingY = 0,
            text = v3.changePhoneNumberKey,
            onActivated = a1.returnToAddPhone,
        }
    )
    v6.Middle = createElement_2("Frame", v7, v8)

    return createElement(u49, v5, v6)
end