-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChatPrompt.Components.DevicePermissionsModal
-- Decompile time: 13.71 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local t = require(CorePackages.Packages.t)
local ArgCheck = require(CorePackages.Workspace.Packages.ArgCheck)
local VoiceChat = require(CorePackages.Workspace.Packages.VoiceChat)
local UIBlox = require(CorePackages.Packages.UIBlox)
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local Assets = require(script.Parent.Parent.Parent.InGameMenu.Resources.Assets)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local getMicDeeplinkDirections = require(script.Parent.Parent.Helpers.getMicDeeplinkDirections)
local getPrimingText = require(script.Parent.Parent.Helpers.getPrimingText)
local GetFFlagSupportGamepadNavInVoiceModals = VoiceChat.Flags.GetFFlagSupportGamepadNavInVoiceModals
local u76 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.OpenSettings")
local u80 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.Ok")
local u84 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Action.NotNow")
local u85 = Images["icons/controls/microphone"]
local u99 = ArgCheck.wrap(
    t.strictInterface({
        titleText = t.string,
        bodyText = t.string,
        handlePrimaryActivated = t.callback,
        handleSecondaryActivated = t.callback,
        Analytics = t.table,
        promptStyle = t.table,
        showPrompt = t.boolean,
        settingsAppAvailable = t.boolean,
        UserInputService = t.table,
    })
)

local function DevicePermissionsModal(a1, a2)
    -- Line: 65
    -- upvalues: u99 (val), getMicDeeplinkDirections (val), getPrimingText (val), GetTextSize (val)
    -- upvalues: GetFFlagSupportGamepadNavInVoiceModals (val), React (val), UIBlox (val), Assets (val), u85 (val)
    -- upvalues: Button (val), ButtonType (val), u84 (val), u76 (val), u80 (val)
    -- types: a1: table
    assert((u99(a1)))

    local v1 = getMicDeeplinkDirections(a1.settingsAppAvailable, a1.UserInputService)
    local v2 = getPrimingText(a1.UserInputService)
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
    local v5 = 0

    if v2 then
        local Font_6 = a1.promptStyle.Font.CaptionHeader.Font
        v5 = 10
            + GetTextSize(
                v2,
                a1.promptStyle.Font.CaptionHeader.RelativeSize * a1.promptStyle.Font.BaseSize,
                Font_6,
                Vector2.new(325, (1 / 0)),
                {addTemporaryPadding = false}
            ).Y
    end

    local v6 = 0

    if v1 then
        local Font_8 = a1.promptStyle.Font.Body.Font
        local Y = GetTextSize(
            v1,
            a1.promptStyle.Font.Body.RelativeSize * a1.promptStyle.Font.BaseSize,
            Font_8,
            Vector2.new(325, (1 / 0)),
            {addTemporaryPadding = false}
        ).Y
        v6 = (if not v2 then 20 else 10) + Y
    end

    local v7 = 4

    if v1 then
        v7 = 4.5
    end

    if v2 then
        v7 = 5.5
    end

    local Stop = if not GetFFlagSupportGamepadNavInVoiceModals() then
        nil
    else
        Enum.SelectionBehavior.Stop
    local v8 = if not GetFFlagSupportGamepadNavInVoiceModals() then nil else true
    local createElement = React.createElement
    local v9 = {
        DisplayOrder = 8,
        IgnoreGuiInset = true,
        OnTopOfCoreBlur = true,
        Enabled = a1.showPrompt,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v10 = {
        Overlay = React.createElement(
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
    local createElement_3 = React.createElement
    local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
    local v11 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = Assets.Images.RoundedRect.Image,
        ImageColor3 = a1.promptStyle.Theme.BackgroundUIDefault.Color,
        ImageTransparency = a1.promptStyle.Theme.BackgroundUIDefault.Transparency,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        ScaleType = Assets.Images.RoundedRect.ScaleType,
    }
    v11.Size = UDim2.new(0, 365, 0, v3 + 5 + v4 + 36 + v7 * 20 + v6 + 55 + v5)
    v11.AutomaticSize = Enum.AutomaticSize.Y
    v11.SliceCenter = Assets.Images.RoundedRect.SliceCenter
    v11.SelectionBehaviorDown = Stop
    v11.SelectionBehaviorLeft = Stop
    v11.SelectionBehaviorRight = Stop
    v11.SelectionBehaviorUp = Stop
    v11.SelectionGroup = v8
    v11.ref = if not GetFFlagSupportGamepadNavInVoiceModals() then nil else a2
    local v12 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 15),
                PaddingBottom = UDim.new(0, 20),
                PaddingLeft = UDim.new(0, 20),
                PaddingRight = UDim.new(0, 20),
            }
        ),
    }
    v12.Layout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    v12.Icon = React.createElement(
        UIBlox.Core.ImageSet.ImageSetLabel,
        {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = u85,
            Size = UDim2.new(0, 55, 0, 55),
        }
    )
    v12.TitleTextContainer = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, v3),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            Padding = React.createElement(
                "UIPadding",
                {PaddingBottom = UDim.new(0, 7)}
            ),
            TitleText = React.createElement(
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
    v12.Divider = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            LayoutOrder = 3,
            BackgroundColor3 = a1.promptStyle.Theme.Divider.Color,
            BackgroundTransparency = a1.promptStyle.Theme.Divider.Transparency,
            Size = UDim2.new(1, 0, 0, 1),
        }
    )
    v12.DividerSpaceContainer = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 15)}
    )
    v12.BodyTextContainer = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 5, Size = UDim2.new(1, 0, 0, v4)},
        {
            BodyText = React.createElement(
                UIBlox.App.Text.StyledTextLabel,
                {
                    lineHeight = 1.2,
                    fontStyle = a1.promptStyle.Font.Body,
                    colorStyle = a1.promptStyle.Theme.TextDefault,
                    textXAlignment = Enum.TextXAlignment.Left,
                    size = UDim2.new(1, 0, 1, 0),
                    text = a1.bodyText,
                }
            ),
        }
    )
    v12.InfoTextContainer = if not v1 then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 6,
                Size = UDim2.new(1, 0, 0, v6 + 20),
            },
            {
                Padding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, if not v2 then 15 else 8),
                        PaddingLeft = UDim.new(0, 8),
                    }
                ),
                TextContainer = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.new(1, 0, 0, v6),
                    },
                    {
                        InfoText = React.createElement(
                            UIBlox.App.Text.StyledTextLabel,
                            {
                                lineHeight = 1.25,
                                fontStyle = a1.promptStyle.Font.Body,
                                colorStyle = a1.promptStyle.Theme.TextEmphasis,
                                textXAlignment = Enum.TextXAlignment.Left,
                                textYAlignment = Enum.TextYAlignment.Top,
                                size = UDim2.new(1, 0, 1, 0),
                                text = v1,
                            }
                        ),
                    }
                ),
            }
        )
    v12.SpaceContainer = if v2 then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 7,
                Size = UDim2.new(1, 0, 0, if not v1 then 20 else 40),
            }
        )
    v12.PrimingTextContainer = if not v2 then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 8, Size = UDim2.new(1, 0, 0, v5)},
            {
                PrimingText = React.createElement(
                    UIBlox.App.Text.StyledTextLabel,
                    {
                        lineHeight = 1.25,
                        fontStyle = a1.promptStyle.Font.Body,
                        colorStyle = a1.promptStyle.Theme.TextDefault,
                        textXAlignment = Enum.TextXAlignment.Left,
                        textYAlignment = Enum.TextYAlignment.Top,
                        size = UDim2.new(1, 0, 1, 0),
                        text = v2,
                    }
                ),
            }
        )
    v12.SpaceContainerTemp = if not v2 then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 9, Size = UDim2.new(1, 0, 0, 30)}
        )
    v12.ButtonContainer = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 10, Size = UDim2.new(1, 0, 0, 36)},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            SecondaryButton = if not a1.settingsAppAvailable then
                nil
            else
                React.createElement(
                    Button,
                    {
                        layoutOrder = 1,
                        buttonType = ButtonType.Secondary,
                        size = UDim2.new(0.5, -5, 0, 36),
                        text = u84,
                        onActivated = a1.handleSecondaryActivated,
                        Selectable = v8,
                    }
                ),
            ConfirmButton = React.createElement(
                Button,
                {
                    layoutOrder = 2,
                    buttonType = ButtonType.PrimarySystem,
                    size = UDim2.new(if not a1.settingsAppAvailable then 1 else 0.5, -5, 0, 36),
                    text = if not a1.settingsAppAvailable then u80 else u76,
                    onActivated = a1.handlePrimaryActivated,
                    Selectable = v8,
                }
            ),
        }
    )
    v10.DialogMainFrame = createElement_3(ImageSetLabel, v11, v12)

    return createElement("ScreenGui", v9, v10)
end

if GetFFlagSupportGamepadNavInVoiceModals() then
    return (React.forwardRef(DevicePermissionsModal))
end

return DevicePermissionsModal