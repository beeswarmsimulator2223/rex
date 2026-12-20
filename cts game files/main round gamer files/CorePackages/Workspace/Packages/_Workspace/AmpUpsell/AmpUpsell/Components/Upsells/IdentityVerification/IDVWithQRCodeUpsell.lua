-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.IdentityVerification.IDVWithQRCodeUpsell
-- Decompile time: 14.30 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AnalyticsService = require(AmpUpsell.Analytics.AnalyticsService)
local sendButtonClickEvent = require(AmpUpsell.Analytics.sendButtonClickEvent)
local AppScreens = require(AmpUpsell.Common.AppScreens)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local useStyle = UIBlox.Core.Style.useStyle
local LinkButton = UIBlox.App.Button.LinkButton
local DirectionsTile = require(script.Parent.DirectionsTile)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local QRCodeDisplay = require(Parent.QRCodeDisplay)
local DisplayQRCode = QRCodeDisplay.DisplayQRCode
local ECLevels = QRCodeDisplay.ECLevels
local ProgressChecklist = require(script.Parent.ProgressChecklist)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local idvWithQRCodeUpsellStrings = (require(AmpUpsell.Common.LocalizationStrings)).idvWithQRCodeUpsellStrings

return function(a1)
    -- Line: 44
    -- upvalues: useLocalization (val), idvWithQRCodeUpsellStrings (val), useStyle (val), AnalyticsService (val)
    -- upvalues: useSelector (val), React (val), PartialPageModal (val), sendButtonClickEvent (val), AppScreens (val)
    -- upvalues: StyledTextLabel (val), DirectionsTile (val), ProgressChecklist (val), DisplayQRCode (val)
    -- upvalues: ECLevels (val), Loading (val), IconSize (val), normalizeFontFace (val), LinkButton (val)
    -- types: a1: table
    local featureName = a1.featureName
    local qrCodeLink = a1.qrCodeLink
    local v1 = useLocalization(idvWithQRCodeUpsellStrings)
    local v2 = useStyle()
    local onClose = a1.onClose
    local openPrivacyPolicyLink = a1.openPrivacyPolicyLink
    local BaseSize = v2.Font.BaseSize
    local Transparency = v2.Theme.TextEmphasis.Transparency
    local v3 = BaseSize * v2.Font.CaptionBody.RelativeSize
    local analyticsService = if not a1.analyticsService then
        AnalyticsService.EventStream
    else
        a1.analyticsService
    local v4 = UDim2.fromOffset(153, 153)
    local latestStepCompleted = a1.latestStepCompleted
    local v5 = latestStepCompleted > 0
    local v6 = useSelector(function(a1) -- Line: 58
        return a1.ScreenSize
    end)
    local createElement = React.createElement
    local v7 = {
        bottomPadding = 0,
        title = v1.title,
        screenSize = v6,
        onCloseClicked = function()
            -- Line: 65
            -- upvalues: sendButtonClickEvent (upval), analyticsService (val), AppScreens (upval), featureName (val)
            -- upvalues: onClose (val)
            sendButtonClickEvent(analyticsService, AppScreens.IDVWithQRCodeUpsell, featureName, "CloseModal")
            onClose()
        end,
    }
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY}
    local v10 = {
        UIPadding = React.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, 24), PaddingBottom = UDim.new(0, 24)}
        ),
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 24),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v11 = {lineHeight = 1, layoutOrder = 0}
    local verifyInBrowser = if not v5 then v1.ageVerifyPrompt else v1.verifyInBrowser
    v11.text = verifyInBrowser
    v11.fontStyle = v2.Font.Header2
    v11.colorStyle = v2.Theme.TextEmphasis
    v11.size = UDim2.new(1, 0, 0, 0)
    v11.textTruncate = Enum.TextTruncate.AtEnd
    v11.textXAlignment = Enum.TextXAlignment.Center
    v11.textYAlignment = Enum.TextYAlignment.Center
    v11.automaticSize = Enum.AutomaticSize.XY
    v10.HeaderText = createElement_5(StyledTextLabel, v11)
    v10.DirectionsFrame = if v5 then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 0,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 144),
                BackgroundColor3 = v2.Theme.BackgroundContrast.Color,
            },
            {
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 8)}
                ),
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, 12),
                        PaddingBottom = UDim.new(0, 12),
                        PaddingLeft = UDim.new(0, 12),
                        PaddingRight = UDim.new(0, 12),
                    }
                ),
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 24),
                    }
                ),
                IDDirection = React.createElement(
                    DirectionsTile,
                    {
                        imagePath = "icons/menu/document",
                        frameHeight = 48,
                        layoutOrder = 1,
                        headerText = v1.idDirectionsHeader,
                        descriptionText = v1.idDirectionsBody,
                    }
                ),
                PhoneDirection = React.createElement(
                    DirectionsTile,
                    {
                        imagePath = "icons/menu/mobile",
                        frameHeight = 48,
                        layoutOrder = 2,
                        headerText = v1.phoneDirectionsHeader,
                        descriptionText = v1.phoneDirectionsBody,
                    }
                ),
            }
        )
    v10.Checklist = if not v5 then
        nil
    else
        React.createElement(
            ProgressChecklist,
            {entryHeight = 18, layoutOrder = 1, latestStepCompleted = latestStepCompleted}
        )
    v10.BeginText = if v5 then
        nil
    else
        React.createElement(
            StyledTextLabel,
            {
                lineHeight = 1,
                layoutOrder = 2,
                text = v1.beginText,
                fontStyle = v2.Font.Header1,
                colorStyle = v2.Theme.TextEmphasis,
                size = UDim2.new(1, 0, 0, 0),
                textTruncate = Enum.TextTruncate.AtEnd,
                textXAlignment = Enum.TextXAlignment.Center,
                textYAlignment = Enum.TextYAlignment.Center,
                automaticSize = Enum.AutomaticSize.XY,
            }
        )
    local createElement_14 = React.createElement
    v11 = {
        BackgroundTransparency = 0,
        LayoutOrder = 3,
        Size = v4,
        BackgroundColor3 = Color3.fromHex("#FFFFFF"),
    }
    local v12 = {}
    local v13 = if qrCodeLink == nil then
        React.createElement(
            Loading,
            {size = IconSize.Medium}
        )
    else
        React.createElement(
            DisplayQRCode,
            {
                sideLength = 150,
                backgroundTransparency = 1,
                ecLevel = ECLevels.EC_LEVEL_1,
                toEncode = qrCodeLink,
            }
        )
    v12.QrCode = v13
    v12.UIListLayout = React.createElement(
        "UIListLayout",
        {
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }
    )
    v12.UICorner = React.createElement(
        "UICorner",
        {CornerRadius = UDim.new(0, 8)}
    )
    v12.UIPadding = React.createElement(
        "UIPadding",
        {
            PaddingBottom = UDim.new(0, 4),
            PaddingLeft = UDim.new(0, 4),
            PaddingRight = UDim.new(0, 4),
            PaddingTop = UDim.new(0, 4),
        }
    )
    v10.QRCodeWrapper = createElement_14("Frame", v11, v12)
    v10.DisclaimerFrame = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 100)},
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
            Disclaimer = if v5 then
                nil
            else
                React.createElement(
                    "TextLabel",
                    {
                        TextWrapped = true,
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Text = v1.disclaimer,
                        FontFace = normalizeFontFace(v2.Tokens.Typography.BodyLarge.Font),
                        TextSize = v3,
                        TextColor3 = v2.Theme.TextDefault.Color,
                        TextTransparency = Transparency,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        Size = UDim2.new(1, 0, 0, 24),
                    }
                ),
            PrivacyPolicy = if v5 then
                nil
            else
                React.createElement(
                    LinkButton,
                    {
                        layoutOrder = 2,
                        fontStyle = "CaptionBody",
                        underlineAlwaysEnabled = true,
                        text = v1.privacyLinkText,
                        onActivated = function()
                            -- Line: 227
                            -- upvalues: sendButtonClickEvent (upval), analyticsService (val), AppScreens (upval)
                            -- upvalues: featureName (val), openPrivacyPolicyLink (val)
                            sendButtonClickEvent(analyticsService, AppScreens.IDVWithQRCodeUpsell, featureName, "OpenPrivacyPolicy")
                            openPrivacyPolicyLink()
                        end,
                    }
                ),
            HavingTroubleInfoText = if not v5 then
                nil
            else
                React.createElement(
                    StyledTextLabel,
                    {
                        lineHeight = 1,
                        layoutOrder = 1,
                        text = v1.havingTroubleInfoText,
                        size = UDim2.new(1, 0, 0.5, 0),
                        fontStyle = v2.Font.CaptionBody,
                        colorStyle = v2.Theme.TextEmphasis,
                        textTruncate = Enum.TextTruncate.AtEnd,
                        textXAlignment = Enum.TextXAlignment.Center,
                        textYAlignment = Enum.TextYAlignment.Center,
                    }
                ),
            DontCloseWindowDisclaimer = if not v5 then
                nil
            else
                React.createElement(
                    StyledTextLabel,
                    {
                        lineHeight = 1,
                        layoutOrder = 2,
                        text = v1.dontCloseWindowDisclaimer,
                        fontStyle = v2.Font.CaptionBody,
                        size = UDim2.new(1, 0, 0.5, 0),
                        colorStyle = v2.Theme.TextEmphasis,
                        textTruncate = Enum.TextTruncate.AtEnd,
                        textXAlignment = Enum.TextXAlignment.Center,
                        textYAlignment = Enum.TextYAlignment.Center,
                    }
                ),
        }
    )
    v8.QRCodeViewFrame = createElement_2("Frame", v9, v10)

    return createElement(PartialPageModal, v7, v8)
end