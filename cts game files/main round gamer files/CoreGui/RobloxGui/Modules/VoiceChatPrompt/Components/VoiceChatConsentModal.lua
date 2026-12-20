-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChatPrompt.Components.VoiceChatConsentModal
-- Decompile time: 14.13 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local t = require(CorePackages.Packages.t)
local ArgCheck = require(CorePackages.Workspace.Packages.ArgCheck)
local VoiceChat = require(CorePackages.Workspace.Packages.VoiceChat)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Checkbox = (require(CorePackages.Packages.Foundation)).Checkbox
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local Assets = require(script.Parent.Parent.Parent.InGameMenu.Resources.Assets)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local GetFFlagSupportGamepadNavInVoiceModals = VoiceChat.Flags.GetFFlagSupportGamepadNavInVoiceModals
local GetFFlagDisablePVUpsellDataConsent = (require(CorePackages.Workspace.Packages.SharedFlags)).GetFFlagDisablePVUpsellDataConsent
local u77 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.TurnOn")
local u81 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.NotNow")
local u85 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.SelectingTurnOn")
local u114 = ArgCheck.wrap(
    t.strictInterface({
        titleText = t.optional(t.string),
        bodyText = t.optional(t.string),
        handlePrimaryActivated = t.optional(t.callback),
        handleSecondaryActivated = t.optional(t.callback),
        Analytics = t.optional(t.table),
        showCheckbox = t.optional(t.boolean),
        promptStyle = t.optional(t.table),
        showPrompt = t.optional(t.boolean),
    })
)

local function VoiceChatConsentModal(a1, a2)
    -- Line: 66
    -- upvalues: u114 (val), React (val), GetTextSize (val), u85 (val), GetFFlagSupportGamepadNavInVoiceModals (val)
    -- upvalues: Roact (val), UIBlox (val), Assets (val), GetFFlagDisablePVUpsellDataConsent (val), Checkbox (val)
    -- upvalues: Button (val), ButtonType (val), u81 (val), u77 (val)
    -- types: a1: table
    local v1
    assert((u114(a1)))

    local v2, u11 = React.useState(false)
    local Font_2 = a1.promptStyle.Font.Header1.Font
    local v3 = 20
        + GetTextSize(
            a1.titleText,
            a1.promptStyle.Font.Header1.RelativeSize * a1.promptStyle.Font.BaseSize,
            Font_2,
            Vector2.new(325, (1 / 0)),
            {addTemporaryPadding = false}
        ).Y
    local Font_4 = a1.promptStyle.Font.Body.Font
    local v4 = 20
        + GetTextSize(
            a1.bodyText,
            a1.promptStyle.Font.Body.RelativeSize * a1.promptStyle.Font.BaseSize,
            Font_4,
            Vector2.new(325, (1 / 0)),
            {addTemporaryPadding = false}
        ).Y
    local Font_6 = a1.promptStyle.Font.CaptionHeader.Font
    local v5 = 20
        + GetTextSize(
            u85,
            a1.promptStyle.Font.CaptionHeader.RelativeSize * a1.promptStyle.Font.BaseSize,
            Font_6,
            Vector2.new(325, (1 / 0)),
            {addTemporaryPadding = false}
        ).Y
    local Stop = if not GetFFlagSupportGamepadNavInVoiceModals() then
        nil
    else
        Enum.SelectionBehavior.Stop
    local v6 = if not GetFFlagSupportGamepadNavInVoiceModals() then nil else true
    local createElement = Roact.createElement
    local v7 = {
        DisplayOrder = 8,
        IgnoreGuiInset = true,
        OnTopOfCoreBlur = true,
        Enabled = a1.showPrompt,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v8 = {
        Overlay = Roact.createElement(
            "TextButton",
            {
                AutoButtonColor = false,
                BorderSizePixel = 0,
                Text = "",
                BackgroundColor3 = a1.promptStyle.Theme.Overlay.Color,
                BackgroundTransparency = a1.promptStyle.Theme.Overlay.Transparency,
                Size = UDim2.new(1, 0, 1, 0),
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
    local v9 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = Assets.Images.RoundedRect.Image,
        ImageColor3 = a1.promptStyle.Theme.BackgroundUIDefault.Color,
        ImageTransparency = a1.promptStyle.Theme.BackgroundUIDefault.Transparency,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        ScaleType = Assets.Images.RoundedRect.ScaleType,
    }
    local new = UDim2.new
    local v10 = if GetFFlagDisablePVUpsellDataConsent() then 0 else 60 + v5
    v9.Size = new(0, 365, 0, v3 + 1 + v4 + 14 + 36 + v10)
    v9.AutomaticSize = Enum.AutomaticSize.Y
    v9.SliceCenter = Assets.Images.RoundedRect.SliceCenter
    v9.SelectionBehaviorDown = Stop
    v9.SelectionBehaviorLeft = Stop
    v9.SelectionBehaviorRight = Stop
    v9.SelectionBehaviorUp = Stop
    v9.SelectionGroup = v6
    v9.ref = if not GetFFlagSupportGamepadNavInVoiceModals() then nil else a2
    local v11 = {
        Padding = Roact.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 20),
                PaddingLeft = UDim.new(0, 20),
                PaddingRight = UDim.new(0, 20),
            }
        ),
    }
    v11.Layout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    v11.TitleTextContainer = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, v3),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            TitleText = Roact.createElement(
                UIBlox.App.Text.StyledTextLabel,
                {
                    fontStyle = a1.promptStyle.Font.Header1,
                    colorStyle = a1.promptStyle.Theme.SystemPrimaryDefault,
                    textXAlignment = Enum.TextXAlignment.Center,
                    size = UDim2.new(1, 0, 1, 0),
                    text = a1.titleText,
                }
            ),
        }
    )
    v11.Divider = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            LayoutOrder = 2,
            BackgroundColor3 = a1.promptStyle.Theme.Divider.Color,
            BackgroundTransparency = a1.promptStyle.Theme.Divider.Transparency,
            Size = UDim2.new(1, 0, 0, 1),
        }
    )
    v11.DividerSpaceContainer = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 7)}
    )
    local createElement_10 = Roact.createElement
    local v12 = {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.new(1, 0, 0, v4)}
    local v13 = {}
    local createElement_11 = Roact.createElement
    local StyledTextLabel_2 = UIBlox.App.Text.StyledTextLabel
    local v14 = {
        lineHeight = 1.2,
        fontStyle = a1.promptStyle.Font.Body,
        colorStyle = a1.promptStyle.Theme.TextDefault,
        textXAlignment = Enum.TextXAlignment.Left,
        size = UDim2.new(1, 0, 1, 0),
        text = a1.bodyText,
    }
    v13.BodyText = createElement_11(StyledTextLabel_2, v14)
    v11.BodyTextContainer = createElement_10("Frame", v12, v13)

    if GetFFlagDisablePVUpsellDataConsent() then
        v1 = nil
    else
        local createElement_12 = Roact.createElement
        v12 = {BackgroundTransparency = 1, LayoutOrder = 5, Size = UDim2.new(1, 0, 0, v5 + 20)}
        v13 = {
            Padding = Roact.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, 15)}
            ),
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                }
            ),
        }
        local showCheckbox = a1.showCheckbox
            and Roact.createElement(
                Checkbox,
                {
                    label = "",
                    isDisabled = false,
                    LayoutOrder = 1,
                    isChecked = v2,
                    onActivated = function(a1) -- Line: 206; upvalues: u11 (val)
                        u11(a1)
                    end,
                }
            )
        v13.Checkbox = showCheckbox
        local createElement_16 = Roact.createElement
        v14 = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(if not a1.showCheckbox then 1 else 0.95, 0, 0, v5),
        }
        local v15 = {}
        local showCheckbox_2 = a1.showCheckbox
            and Roact.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, 10)}
            )
        v15.Padding = showCheckbox_2
        v15.InfoText = Roact.createElement(
            UIBlox.App.Text.StyledTextLabel,
            {
                lineHeight = 1.15,
                fontStyle = a1.promptStyle.Font.CaptionHeader,
                colorStyle = a1.promptStyle.Theme.TextDefault,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Top,
                size = UDim2.new(1, 0, 1, 0),
                text = u85,
            }
        )
        v13.TextContainer = createElement_16("Frame", v14, v15)
        v1 = createElement_12("Frame", v12, v13)
    end

    v11.InfoTextContainer = v1
    v11.SpaceContainer = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 6, Size = UDim2.new(1, 0, 0, 10)}
    )
    local createElement_20 = Roact.createElement
    v12 = {
        BackgroundTransparency = 1,
        LayoutOrder = 7,
        Size = UDim2.new(1, 0, 0, 36),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    v13 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 12),
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
        SecondaryButton = Roact.createElement(
            Button,
            {
                layoutOrder = 1,
                buttonType = ButtonType.Secondary,
                size = UDim2.new(0.5, -5, 0, 36),
                text = u81,
                onActivated = a1.handleSecondaryActivated,
                Selectable = v6,
            }
        ),
    }
    local createElement_23 = Roact.createElement
    v14 = {
        layoutOrder = 2,
        buttonType = ButtonType.PrimarySystem,
        size = UDim2.new(0.5, -5, 0, 36),
        text = u77,
    }
    local showCheckbox_3 = a1.showCheckbox and not v2
    v14.isDisabled = showCheckbox_3
    v14.onActivated = a1.handlePrimaryActivated
    v14.Selectable = v6
    v13.ConfirmButton = createElement_23(Button, v14)
    v11.ButtonContainer = createElement_20("Frame", v12, v13)
    v8.DialogMainFrame = createElement_3(ImageSetLabel, v9, v11)

    return createElement("ScreenGui", v7, v8)
end

if GetFFlagSupportGamepadNavInVoiceModals() then
    return (React.forwardRef(VoiceChatConsentModal))
end

return VoiceChatConsentModal