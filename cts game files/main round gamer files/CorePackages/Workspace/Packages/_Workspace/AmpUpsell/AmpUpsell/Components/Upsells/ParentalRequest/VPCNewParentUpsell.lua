-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.ParentalRequest.VPCNewParentUpsell
-- Decompile time: 22.52 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local LinkButton = UIBlox.App.Button.LinkButton
local TextField = UIBlox.App.Input.TextField
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Cryo = require(Parent.Cryo)
local useOnScreenKeyboardHeight = require(AmpUpsell.Common.useOnScreenKeyboardHeight)
local GetFFlagEnableVPCUpsellFoundationDialogHardening = require(AmpUpsell.Flags.GetFFlagEnableVPCUpsellFoundationDialogHardening)
local GetShouldUseFoundationUIVPCUpsell = require(AmpUpsell.Flags.GetShouldUseFoundationUIVPCUpsell)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Text = Foundation.Text
local u72 = UDim2.new(1, 0, 0, 0)

local function selectScreenSize(a1) -- Line: 44
    return a1.ScreenSize
end

return function(a1)
    -- Line: 48
    -- upvalues: useSelector (val), selectScreenSize (val), useOnScreenKeyboardHeight (val)
    -- upvalues: GetShouldUseFoundationUIVPCUpsell (val), useStyle (val), useLocalization (val), Cryo (val)
    -- upvalues: GetFFlagEnableVPCUpsellFoundationDialogHardening (val), React (val), Dialog (val), DialogSize (val)
    -- upvalues: u72 (val), Text (val), TextField (val), LinkButton (val), ButtonVariant (val), StyledTextLabel (val)
    -- upvalues: InteractiveAlert (val), ButtonType (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8
    local onCollectEmailAndSendRequest = a1.onCollectEmailAndSendRequest
    local onCancel = a1.onCancel
    local v9 = useSelector(selectScreenSize)
    local onTextChange = a1.onTextChange
    local canSendRequest = a1.canSendRequest
    local textInput = a1.textInput
    local errorText = a1.errorText
    local openPrivacyPolicyLink = a1.openPrivacyPolicyLink
    local isChildSubjectToParentalControls = a1.isChildSubjectToParentalControls
    local v10 = useOnScreenKeyboardHeight()
    local disablePortal = if not a1.disablePortal then false else a1.disablePortal
    local v11 = GetShouldUseFoundationUIVPCUpsell(if not a1.isInExperienceEntry then false else a1.isInExperienceEntry)
    local u26 = useStyle()
    local u45 = useLocalization(
        Cryo.Dictionary.join(
            a1.messageStrings,
            {
                directionsTextSubjectToParentalControls = {"Feature.Parents.Description.EnterParentEmailV4", lineBreak = "\n\n"},
                directionsTextNotSubjectToParentalControls = {
                    "Feature.Parents.Description.EnterParentEmailWithoutParentalControl",
                    lineBreak = "\n\n",
                },
                privacyPolicyFooter = {"Feature.Parents.Description.ParentalEmailFooter", linkStart = "", linkEnd = ""},
            }
        )
    )
    local titleText = u45.titleText
    local buttonText = u45.buttonText
    local u72_2 = if not isChildSubjectToParentalControls then
        if not v11 then
            string.format("%s\n", u45.directionsTextNotSubjectToParentalControls)
        else
            string.format("%s\n\n%s\n", u45.childInstructions, u45.parentInstructionsNoPC)
    else
        if not v11 then
            string.format("%s\n", u45.directionsTextSubjectToParentalControls)
        else
            string.format("%s\n\n%s\n", u45.childInstructions, u45.parentInstructionsPC)
    local textFieldHeaderText = u45.textFieldHeaderText

    if not v11 then
        local createElement_31 = React.createElement
        local v12 = {bottomPadding = 0, title = titleText, screenSize = v9}
        v1 = v10 > 0 and UDim2.new(0.5, 0, 1, -v10 * 0.8) or UDim2.fromScale(0.5, 0.5)
        v12.position = v1
        v12.anchorPoint = v10 > 0 and Vector2.new(0.5, 1) or nil
        v12.buttonStackInfo = {
            buttons = {
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {
                        onActivated = function() -- Line: 321; upvalues: onCollectEmailAndSendRequest (val), textInput (val)
                            onCollectEmailAndSendRequest(textInput)
                        end,
                        text = buttonText,
                        isDisabled = not canSendRequest,
                    },
                },
            },
        }
        v12.onCloseClicked = onCancel

        function v12.middleContent()
            -- Line: 332
            -- upvalues: React (upval), StyledTextLabel (upval), u72_2 (ref), u26 (val), textFieldHeaderText (val)
            -- upvalues: TextField (upval), textInput (val), u45 (val), errorText (val), onTextChange (val)
            -- upvalues: LinkButton (upval), openPrivacyPolicyLink (val)
            local createElement = React.createElement
            local v1 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY}
            local v2 = {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                    }
                ),
                HeaderText = React.createElement(
                    StyledTextLabel,
                    {
                        textWrapped = true,
                        layoutOrder = 1,
                        text = u72_2,
                        fontStyle = u26.Font.CaptionHeader,
                        colorStyle = u26.Theme.TextDefault,
                        textXAlignment = Enum.TextXAlignment.Left,
                        textYAlignment = Enum.TextYAlignment.Top,
                        automaticSize = Enum.AutomaticSize.XY,
                    }
                ),
            }
            local createElement_4 = React.createElement
            local v3 = {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                AutomaticSize = Enum.AutomaticSize.XY,
            }
            local v4 = {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        Padding = UDim.new(0, 10),
                    }
                ),
                TextFieldHeader = React.createElement(
                    StyledTextLabel,
                    {
                        textWrapped = true,
                        layoutOrder = 0,
                        text = textFieldHeaderText,
                        fontStyle = u26.Font.Header2,
                        colorStyle = u26.Theme.TextDefault,
                        automaticSize = Enum.AutomaticSize.XY,
                    }
                ),
            }
            local createElement_7 = React.createElement
            local v5 = {
                required = true,
                layoutOrder = 1,
                text = textInput,
                placeholder = u45.emailPlaceholder,
                hint = errorText,
                error = not (errorText == ""),
                onChange = onTextChange,
                width = UDim.new(1, 0),
            }
            v4.TextField = createElement_7(TextField, v5)
            v2.TextboxFrame = createElement_4("Frame", v3, v4)
            v2.DisclaimerFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                        }
                    ),
                    Disclaimer = React.createElement(
                        StyledTextLabel,
                        {
                            textWrapped = true,
                            layoutOrder = 1,
                            text = u45.privacyPolicyFooter,
                            fontStyle = u26.Font.Footer,
                            colorStyle = u26.Theme.TextDefault,
                            textXAlignment = Enum.TextXAlignment.Left,
                            automaticSize = Enum.AutomaticSize.XY,
                        }
                    ),
                    PrivacyPolicy = React.createElement(
                        LinkButton,
                        {
                            layoutOrder = 2,
                            fontStyle = "Footer",
                            underlineAlwaysEnabled = false,
                            text = u45.privacyLinkText,
                            onActivated = openPrivacyPolicyLink,
                        }
                    ),
                }
            )

            return createElement("Frame", v1, v2)
        end

        return (createElement_31(InteractiveAlert, v12))
    end

    if GetFFlagEnableVPCUpsellFoundationDialogHardening() then
        local createElement = React.createElement
        local Root = Dialog.Root
        v1 = {
            hasBackdrop = true,
            size = DialogSize.Large,
            onClose = onCancel,
            disablePortal = disablePortal,
        }
        v2 = {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = titleText}
            ),
        }
        local createElement_3 = React.createElement
        local Content = Dialog.Content
        v3 = {}
        local createElement_4 = React.createElement
        v4 = {BackgroundTransparency = 1, Size = u72, AutomaticSize = Enum.AutomaticSize.Y}
        v5 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }
            ),
            HeaderText = React.createElement(
                Dialog.Text,
                {LayoutOrder = 1, Text = u72_2}
            ),
        }
        local createElement_7 = React.createElement
        v6 = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = u72,
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        v7 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    Padding = UDim.new(0, 10),
                }
            ),
            TextFieldHeader = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-title-large text-wrap text-align-x-left",
                    LayoutOrder = 0,
                    Text = textFieldHeaderText,
                }
            ),
        }
        local createElement_10 = React.createElement
        v8 = {
            required = true,
            layoutOrder = 1,
            text = textInput,
            placeholder = u45.emailPlaceholder,
            hint = errorText,
            error = not (errorText == ""),
            onChange = onTextChange,
            width = UDim.new(1, 0),
        }
        v7.TextField = createElement_10(TextField, v8)
        v5.TextboxFrame = createElement_7("Frame", v6, v7)
        v5.DisclaimerFrame = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = u72,
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                    }
                ),
                Disclaimer = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-caption-medium text-wrap text-align-x-left",
                        LayoutOrder = 1,
                        Text = u45.privacyPolicyFooter,
                    }
                ),
                PrivacyPolicy = React.createElement(
                    LinkButton,
                    {
                        layoutOrder = 2,
                        fontStyle = "Footer",
                        underlineAlwaysEnabled = false,
                        text = u45.privacyLinkText,
                        onActivated = openPrivacyPolicyLink,
                    }
                ),
            }
        )
        v3.Frame = createElement_4("Frame", v4, v5)
        v2.DialogContent = createElement_3(
            Content,
            {LayoutOrder = 2},
            v3
        )
        v2.DialogActions = React.createElement(
            Dialog.Actions,
            {
                LayoutOrder = 3,
                actions = {
                    {
                        text = buttonText,
                        variant = ButtonVariant.Standard,
                        onActivated = function() -- Line: 187; upvalues: onCollectEmailAndSendRequest (val), textInput (val)
                            onCollectEmailAndSendRequest(textInput)
                        end,
                        isDisabled = not canSendRequest,
                    },
                },
            }
        )

        return (createElement(Root, v1, v2))
    end

    local createElement_16 = React.createElement
    local Root_2 = Dialog.Root
    v1 = {size = DialogSize.Large, onClose = onCancel, disablePortal = disablePortal}
    v2 = {
        DialogTitle = React.createElement(
            Dialog.Title,
            {text = titleText}
        ),
    }
    local createElement_18 = React.createElement
    local Content_2 = Dialog.Content
    v3 = {}
    local createElement_19 = React.createElement
    v4 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY}
    v5 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
            }
        ),
        HeaderText = React.createElement(
            StyledTextLabel,
            {
                textWrapped = true,
                layoutOrder = 1,
                lineHeight = 1,
                text = u72_2,
                fontStyle = u26.Font.CaptionHeader,
                colorStyle = u26.Theme.TextDefault,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Top,
                automaticSize = Enum.AutomaticSize.XY,
            }
        ),
    }
    local createElement_22 = React.createElement
    v6 = {BackgroundTransparency = 1, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.XY}
    v7 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, 10),
            }
        ),
        TextFieldHeader = React.createElement(
            StyledTextLabel,
            {
                textWrapped = true,
                layoutOrder = 0,
                text = textFieldHeaderText,
                fontStyle = u26.Font.Header2,
                colorStyle = u26.Theme.TextDefault,
                automaticSize = Enum.AutomaticSize.XY,
            }
        ),
    }
    local createElement_25 = React.createElement
    v8 = {
        required = true,
        layoutOrder = 1,
        text = textInput,
        placeholder = u45.emailPlaceholder,
        hint = errorText,
        error = not (errorText == ""),
        onChange = onTextChange,
        width = UDim.new(1, 0),
    }
    v7.TextField = createElement_25(TextField, v8)
    v5.TextboxFrame = createElement_22("Frame", v6, v7)
    v5.DisclaimerFrame = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 3, AutomaticSize = Enum.AutomaticSize.XY},
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }
            ),
            Disclaimer = React.createElement(
                StyledTextLabel,
                {
                    textWrapped = true,
                    layoutOrder = 1,
                    lineHeight = 1,
                    text = u45.privacyPolicyFooter,
                    fontStyle = u26.Font.Footer,
                    colorStyle = u26.Theme.TextDefault,
                    textXAlignment = Enum.TextXAlignment.Left,
                    automaticSize = Enum.AutomaticSize.XY,
                }
            ),
            PrivacyPolicy = React.createElement(
                LinkButton,
                {
                    layoutOrder = 2,
                    fontStyle = "Footer",
                    underlineAlwaysEnabled = false,
                    text = u45.privacyLinkText,
                    onActivated = openPrivacyPolicyLink,
                }
            ),
        }
    )
    v3.Frame = createElement_19("Frame", v4, v5)
    v2.DialogContent = createElement_18(
        Content_2,
        {LayoutOrder = 2},
        v3
    )
    v2.DialogActions = React.createElement(
        Dialog.Actions,
        {
            LayoutOrder = 3,
            actions = {
                {
                    text = buttonText,
                    variant = ButtonVariant.Standard,
                    onActivated = function() -- Line: 301; upvalues: onCollectEmailAndSendRequest (val), textInput (val)
                        onCollectEmailAndSendRequest(textInput)
                    end,
                    isDisabled = not canSendRequest,
                },
            },
        }
    )

    return (createElement_16(Root_2, v1, v2))
end