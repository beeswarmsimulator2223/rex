-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.IdentityVerification.IDVDirectLinkUpsell
-- Decompile time: 10.53 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AnalyticsService = require(AmpUpsell.Analytics.AnalyticsService)
local sendButtonClickEvent = require(AmpUpsell.Analytics.sendButtonClickEvent)
local AppScreens = require(AmpUpsell.Common.AppScreens)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local useStyle = UIBlox.Core.Style.useStyle
local LinkButton = UIBlox.App.Button.LinkButton
local idvWithQRCodeUpsellStrings = require(AmpUpsell.Common.LocalizationStrings).idvWithQRCodeUpsellStrings
local DirectionsTile = require(script.Parent.DirectionsTile)
local ProgressChecklist = require(script.Parent.ProgressChecklist)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector

return function(a1)
    -- Line: 37
    -- upvalues: useLocalization (val), idvWithQRCodeUpsellStrings (val), useStyle (val), AnalyticsService (val)
    -- upvalues: useSelector (val), React (val), PartialPageModal (val), sendButtonClickEvent (val), AppScreens (val)
    -- upvalues: ButtonType (val), DirectionsTile (val), ProgressChecklist (val), normalizeFontFace (val), Roact (val)
    -- upvalues: LinkButton (val)
    -- types: a1: table
    local featureName = a1.featureName
    local v1 = useLocalization(idvWithQRCodeUpsellStrings)
    local v2 = useStyle()
    local onClose = a1.onClose
    local openPrivacyPolicyLink = a1.openPrivacyPolicyLink
    local BaseSize = v2.Font.BaseSize
    local Transparency = v2.Theme.TextEmphasis.Transparency
    local v3 = BaseSize * v2.Font.CaptionBody.RelativeSize
    local analyticsService = a1.analyticsService

    if not analyticsService then
        analyticsService = AnalyticsService.EventStream
    end

    local idvLink = a1.idvLink
    local latestStepCompleted = a1.latestStepCompleted
    local v4 = latestStepCompleted > 0
    local openIdvLink = a1.openIdvLink
    local v5 = useSelector(function(a1) -- Line: 51
        return a1.ScreenSize
    end)
    local createElement = React.createElement
    local v6 = {title = v1.title, screenSize = v5}
    local v7 = {analyticsService, featureName}
    v6.onCloseClicked = React.useCallback(
        function()
            -- Line: 58
            -- upvalues: sendButtonClickEvent (upval), analyticsService (val), AppScreens (upval), featureName (val)
            -- upvalues: onClose (val)
            sendButtonClickEvent(analyticsService, AppScreens.IDVDirectLinkUpsell, featureName, "CloseModal")
            onClose()
        end,
        v7
    )
    local v8 = {buttonHeight = 36, forcedFillDirection = Enum.FillDirection.Vertical}
    local v9 = {}
    v7 = {buttonType = ButtonType.Secondary}
    local v10 = {isDisabled = false}
    local v11 = {analyticsService, featureName}
    v10.onActivated = React.useCallback(
        function()
            -- Line: 70
            -- upvalues: sendButtonClickEvent (upval), analyticsService (val), AppScreens (upval), featureName (val)
            -- upvalues: onClose (val)
            sendButtonClickEvent(analyticsService, AppScreens.IDVDirectLinkUpsell, featureName, "CloseModal")
            onClose()
        end,
        v11
    )
    v10.text = v1.cancel
    v7.props = v10
    v10 = {buttonType = ButtonType.PrimarySystem}
    local v12 = {isDisabled = false}
    local v13 = {openIdvLink, idvLink, analyticsService, featureName}
    v12.onActivated = React.useCallback(
        function()
            -- Line: 81
            -- upvalues: idvLink (val), sendButtonClickEvent (upval), analyticsService (val), AppScreens (upval)
            -- upvalues: featureName (val), openIdvLink (val)
            if idvLink ~= nil then
                sendButtonClickEvent(analyticsService, AppScreens.IDVDirectLinkUpsell, featureName, "OpenIdvLink")
                openIdvLink(idvLink)
            end
        end,
        v13
    )
    v12.text = v1.startVerification
    v10.props = v12
    v9[1] = v7
    v9[2] = v10
    v8.buttons = v9
    v6.buttonStackProps = v8
    v8 = {}
    local createElement_2 = React.createElement
    v10 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY}
    v12 = {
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
    local v14 = if v4 then
        React.createElement(
            ProgressChecklist,
            {entryHeight = 18, layoutOrder = 1, latestStepCompleted = latestStepCompleted}
        )
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 0,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 72),
                BackgroundColor3 = v2.Theme.BackgroundContrast.Color,
            },
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, 12),
                        PaddingBottom = UDim.new(0, 12),
                        PaddingLeft = UDim.new(0, 12),
                        PaddingRight = UDim.new(0, 12),
                    }
                ),
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 8)}
                ),
                IDDirection = React.createElement(
                    DirectionsTile,
                    {
                        imagePath = "icons/menu/document",
                        frameHeight = 48,
                        headerText = v1.idDirectionsHeader,
                        descriptionText = v1.idDirectionsBody,
                    }
                ),
            }
        )
    v12.DirectionsFrameOrProgressChecklist = v14
    v12.DisclaimerFrame = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 100)},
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
                    TextXAlignment = Enum.TextXAlignment.Left,
                    AutomaticSize = Enum.AutomaticSize.XY,
                }
            ),
            PrivacyPolicy = Roact.createElement(
                LinkButton,
                {
                    layoutOrder = 2,
                    fontStyle = "CaptionBody",
                    underlineAlwaysEnabled = true,
                    text = v1.privacyLinkText,
                    onActivated = function()
                        -- Line: 173
                        -- upvalues: sendButtonClickEvent (upval), analyticsService (val), AppScreens (upval)
                        -- upvalues: featureName (val), openPrivacyPolicyLink (val)
                        sendButtonClickEvent(analyticsService, AppScreens.IDVDirectLinkUpsell, featureName, "OpenPrivacyPolicy")
                        openPrivacyPolicyLink()
                    end,
                }
            ),
        }
    )
    v8.DirectLinkViewFrame = createElement_2("Frame", v10, v12)

    return createElement(PartialPageModal, v6, v8)
end