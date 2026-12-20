-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.RobuxUpsellPrompt
-- Decompile time: 41.29 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local FitFrameVertical = require(Parent_2.RoactFitComponents).FitFrameVertical
local Colors = require(Parent_2.Style).Colors
local UIBlox = require(Parent_2.UIBlox)
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local withStyle = UIBlox.Core.Style.withStyle
local FFlagLowCogsBannerInfoIcon = require(Parent.Flags.FFlagLowCogsBannerInfoIcon)
local InfoIconWithTooltip = require(Parent.Generic.InfoIconWithTooltip)
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent_2.AppLocales).Localization
local LocalizationProvider = require(Parent_2.Localization).LocalizationProvider
local withLocalization = require(Parent_2.Localization).withLocalization
local IXPServiceWrapper = require(Parent_2.IXPServiceWrapper).IXPServiceWrapper
local SharedFlags = require(Parent_2.SharedFlags)
local default = require(Parent_2.LoggingProtocol).default
local LegacyUpsellCounter = require(Parent.Generic.Events.LegacyUpsellCounter)
local logger = require(Parent.Utility.logger)
local FFlagMobilePopularItemBadgingExperimentEnabled = require(Parent.Flags.FFlagMobilePopularItemBadgingExperimentEnabled)

require(Parent.Flags.GetFStringMobilePopularItemBadgingLayer)

local ProductDetails = require(Parent_3.ProductDetails)
local ProductDetailsNew = require(Parent_3.ProductDetailsNew)
local Constants = require(Parent.Generic.Constants)
local getEnableCondenseRobuxUpsell = require(Parent.Flags.getEnableCondenseRobuxUpsell)
local FFlagIntroduceMetricsLegacyUpsell = require(Parent.Flags.FFlagIntroduceMetricsLegacyUpsell)
local v1 = Roact.Component:extend(script.Name)
v1.defaultProps = {
    isLoading = false,
    isDisabled = false,
    isDelayedInput = false,
    isQuest = false,
    enableInputDelayed = false,
    inputDelaySec = 3,
    isVng = false,
    anchorPoint = Vector2.new(0.5, 0.5),
    position = UDim2.new(0.5, 0, 0.5, 0),
}

function v1.init(a1) -- Line: 109; upvalues: Roact (val), getEnableCondenseRobuxUpsell (val), Constants (val)
    a1.contentRef = Roact.createRef()
    a1.state = {
        isCondensed = false,
        contentSize = Vector2.new(0, 0),
        footerSize = Vector2.new(0, 0),
    }

    function a1.validateCondensedCondition(a1_2)
        -- Line: 117
        -- upvalues: getEnableCondenseRobuxUpsell (upval), Constants (upval), a1 (val)
        -- types: a1_2: userdata
        if not getEnableCondenseRobuxUpsell() then
            return
        end

        local v1 = a1_2.AbsoluteSize.Y + Constants.MODAL_HEIGHT_WITHOUT_CONTENT
            + Constants.MODAL_NORMAL_SECTION_PADDING * 2
            + Constants.MODAL_NORMAL_BUTTON_HEIGHT * 2

        if a1.state.isCondensed then
            a1:setState({
                isCondensed = a1.props.screenSize.Y
                    < v1
                        + (Constants.MODAL_NORMAL_CONTENT_PADDING
                            - Constants.MODAL_CONDENSED_CONTENT_PADDING)
                            * 6
                        + (Constants.MODAL_NORMAL_BUTTON_MARGIN
                            - Constants.MODAL_CONDENSED_BUTTON_MARGIN)
                        + (Constants.NORMAL_ICON_SIZE - Constants.CONDENSED_ICON_SIZE),
            })
            return
        end

        a1:setState({
            isCondensed = a1.props.screenSize.Y < v1 + Constants.MODAL_NORMAL_BUTTON_MARGIN,
        })
    end

    function a1.changeContentSize(a1_2) -- Line: 145; upvalues: a1 (val)
        a1.validateCondensedCondition(a1_2)

        if a1.state.contentSize ~= a1_2.AbsoluteSize then
            a1:setState({contentSize = a1_2.AbsoluteSize})
        end
    end
end

function v1.didMount(a1)
    -- Line: 155
    -- upvalues: FFlagIntroduceMetricsLegacyUpsell (val), logger (val), default (val), LegacyUpsellCounter (val)
    if FFlagIntroduceMetricsLegacyUpsell then
        logger.debug({message = "Legacy Upsell Modal Shown"})

        default:logRobloxTelemetryCounter(
            LegacyUpsellCounter.LegacyUpsellShownCounter,
            1,
            {}
        )
    end
end

function v1.render(a1)
    -- Line: 164
    -- upvalues: SharedFlags (val), Roact (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), FFlagMobilePopularItemBadgingExperimentEnabled (val)
    -- upvalues: MultiTextLocalizer (val)
    local v1 = if not a1.props.isVng then
        "IAPExperience.RobuxUpsell.Text.DisclosureTermsURL"
    else
        "IAPExperience.RobuxUpsell.Text.VNGDisclosureTermsURL"

    if SharedFlags.FFlagLowCogsBannerExperiment then
        return Roact.createElement(
            LocalizationProvider,
            {localization = Localization.new(LocalizationService.RobloxLocaleId)},
            {Alert = a1:renderNewAlert()}
        )
    end

    if FFlagMobilePopularItemBadgingExperimentEnabled then
        return Roact.createElement(
            LocalizationProvider,
            {localization = Localization.new(LocalizationService.RobloxLocaleId)},
            {Alert = a1:renderAlertNewProductDetails()}
        )
    end

    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                InsufficientRobuxTitle = {key = "IAPExperience.RobuxUpsell.Title.InsufficientRobux"},
                AdditionalRobux = {key = "IAPExperience.RobuxUpsell.Text.AdditionalRobux"},
                WouldYouBuy = {key = "IAPExperience.RobuxUpsell.Text.WouldYouBuy"},
                DisclosurePayment = {key = "IAPExperience.RobuxUpsell.Text.DisclosurePayment"},
                DisclosureTermsURL = {key = v1},
                TermsOfUse = {key = "IAPExperience.RobuxUpsell.Text.TermsOfUse"},
                BuyRobuxButton = {key = "IAPExperience.RobuxUpsell.Action.BuyRobuxAndItem"},
                ButtonCancel = {key = "IAPExperience.RobuxUpsell.Action.Cancel"},
                LoadingText = {key = "IAPExperience.RobuxUpsell.Text.Loading"},
                PurchaseNotAvialableForQuest = {key = "IAPExperience.RobuxUpsell.Text.PurchaseNotAvailableOnHeadSet"},
            },
            render = function(a1_2) -- Line: 222; upvalues: a1 (val); types: a1_2: table
                return a1:renderAlert(a1_2)
            end,
        }
    )
end

function v1:renderAlert(a2)
    -- Line: 228
    -- upvalues: withStyle (val), getEnableCondenseRobuxUpsell (val), Roact (val), InteractiveAlert (val)
    -- upvalues: FitFrameVertical (val), Constants (val), ProductDetails (val), normalizeFontFace (val)
    -- upvalues: ButtonType (val)
    -- types: self: table, a2: table
    local props = self.props
    local state = self.state

    return withStyle(function(a1)
        -- Line: 232
        -- upvalues: getEnableCondenseRobuxUpsell (upval), state (val), props (val), a2 (val), Roact (upval)
        -- upvalues: InteractiveAlert (upval), FitFrameVertical (upval), Constants (upval), self (val)
        -- upvalues: ProductDetails (upval), normalizeFontFace (upval), ButtonType (upval)
        local v1
        local Theme = a1.Theme
        local Font = a1.Font
        local u15 = Font.BaseSize * Font.Body.RelativeSize

        if getEnableCondenseRobuxUpsell() then
            u15 = state.isCondensed and u15 * 0.9 or u15
        end

        local v2 = props.itemRobuxCost - props.balanceAmount
        local u33 = a2.AdditionalRobux:gsub("{robux}", (utf8.char(57346)) .. (tostring(v2)))
        local v3 = string.format("<font color=\"rgb(%s)\">%s%s</font>", tostring((Color3.new(math.round(Theme.TextEmphasis.Color.R * 255), math.round(Theme.TextEmphasis.Color.G * 255), (math.round(Theme.TextEmphasis.Color.B * 255))))), utf8.char(57346), (tostring(props.robuxPurchaseAmount)))
        local u76 = a2.WouldYouBuy:gsub("{robux}", v3)
        local u81 = string.split(a2.DisclosureTermsURL, "{termsofuse}")
        local TermsOfUse = a2.TermsOfUse

        if props.termsOfUseActivated then
            TermsOfUse = "<u>" .. TermsOfUse .. "</u>"
        end

        local createElement = Roact.createElement
        local v4 = {
            screenSize = props.screenSize,
            position = props.position,
            anchorPoint = props.anchorPoint,
            title = a2.InsufficientRobuxTitle,
            middleContent = function()
                -- Line: 268
                -- upvalues: Roact (upval), FitFrameVertical (upval), getEnableCondenseRobuxUpsell (upval)
                -- upvalues: state (upval), Constants (upval), self (upval), ProductDetails (upval), props (upval)
                -- upvalues: Theme (val), normalizeFontFace (upval), a1 (val), u33 (val), u76 (val), u15 (ref)
                -- upvalues: a2 (upval), u81 (val), TermsOfUse (ref)
                local v1
                local createElement = Roact.createElement
                local v2 = FitFrameVertical
                local v3 = {
                    BackgroundTransparency = 1,
                    width = UDim.new(1, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
                local v4 = if not getEnableCondenseRobuxUpsell() then
                    UDim.new(0, Constants.MODAL_NORMAL_CONTENT_PADDING)
                else
                    UDim.new(0, state.isCondensed and Constants.MODAL_CONDENSED_CONTENT_PADDING or Constants.MODAL_NORMAL_CONTENT_PADDING)
                v3.contentPadding = v4
                v3[Roact.Ref] = self.contentRef
                v3[Roact.Change.AbsoluteSize] = self.changeContentSize
                v4 = {}
                local createElement_2 = Roact.createElement
                local v5 = {
                    layoutOrder = 1,
                    model = props.model,
                    itemIcon = props.itemIcon,
                    itemName = props.itemName,
                    itemRobuxCost = props.itemRobuxCost,
                }
                v5.itemIconWidth = getEnableCondenseRobuxUpsell()
                    and state.isCondensed and Constants.CONDENSED_ICON_SIZE
                    or nil
                v5.itemIconHeight = getEnableCondenseRobuxUpsell()
                    and state.isCondensed and Constants.CONDENSED_ICON_SIZE
                    or nil
                v4.ProductDetails = createElement_2(ProductDetails, v5)
                v4.Underline = Roact.createElement(
                    "Frame",
                    {
                        LayoutOrder = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Theme.Divider.Color,
                        BackgroundTransparency = Theme.Divider.Transparency,
                        Size = UDim2.new(1, 0, 0, 1),
                    }
                )
                v4.AdditionalBuyText = Roact.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 3,
                        BackgroundTransparency = 1,
                        RichText = true,
                        TextWrapped = true,
                        Size = UDim2.new(0, self.state.contentSize.X, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                        Text = if not self.props.isQuest then u33 .. " " .. u76 else u33,
                        TextSize = u15,
                        TextColor3 = Theme.TextDefault.Color,
                        TextTransparency = Theme.TextDefault.Transparency,
                    }
                )
                v4.Underline2 = Roact.createElement(
                    "Frame",
                    {
                        LayoutOrder = 4,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Theme.Divider.Color,
                        BackgroundTransparency = Theme.Divider.Transparency,
                        Size = UDim2.new(1, 0, 0, 1),
                    }
                )
                local createElement_6 = Roact.createElement
                v5 = {
                    LayoutOrder = 5,
                    BackgroundTransparency = 1,
                    width = UDim.new(1, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    contentPadding = UDim.new(0, 1),
                }
                local v6 = {}
                local createElement_7 = Roact.createElement
                local v7 = {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                }
                local PurchaseNotAvailableOnHeadSet = if not self.props.isQuest then
                    a2.DisclosurePayment
                else
                    a2.PurchaseNotAvailableOnHeadSet
                v7.Text = PurchaseNotAvailableOnHeadSet
                v7.TextSize = u15
                v7.TextColor3 = Theme.TextDefault.Color
                v7.TextTransparency = Theme.TextDefault.Transparency
                v6.DisclosurePayment = createElement_7("TextLabel", v7)

                if not self.props.isQuest then
                    local createElement_8 = Roact.createElement
                    v7 = {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        width = UDim.new(1, 0),
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        contentPadding = UDim.new(0, 1),
                    }
                    local v8 = {
                        BeforeDisclosureText = Roact.createElement(
                            "TextLabel",
                            {
                                LayoutOrder = 0,
                                BackgroundTransparency = 1,
                                AutomaticSize = Enum.AutomaticSize.XY,
                                FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                                Text = u81[1],
                                TextSize = u15,
                                TextColor3 = Theme.TextDefault.Color,
                                TextTransparency = Theme.TextDefault.Transparency,
                            }
                        ),
                    }
                    local createElement_10 = Roact.createElement
                    local v9 = {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        RichText = true,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                        Text = TermsOfUse,
                        TextSize = u15,
                        TextColor3 = Theme.TextDefault.Color,
                        TextTransparency = Theme.TextDefault.Transparency,
                        Selectable = props.termsOfUseActivated ~= nil,
                    }
                    v9[Roact.Event.Activated] = props.termsOfUseActivated
                    v8.TermsOfUse = createElement_10("TextButton", v9)
                    v8.AfterDisclosureText = Roact.createElement(
                        "TextLabel",
                        {
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                            Text = u81[2],
                            TextSize = u15,
                            TextColor3 = Theme.TextDefault.Color,
                            TextTransparency = Theme.TextDefault.Transparency,
                        }
                    )
                    v1 = createElement_8(FitFrameVertical, v7, v8)
                else
                    v1 = nil
                end

                v6.DisclosureTermsFrame = v1
                v4.DisclosureFrame = createElement_6(FitFrameVertical, v5, v6)

                return createElement(v2, v3, v4)
            end,
        }
        local v5 = {forcedFillDirection = Enum.FillDirection.Vertical}
        local MODAL_CONDENSED_BUTTON_MARGIN = getEnableCondenseRobuxUpsell()
            and state.isCondensed and Constants.MODAL_CONDENSED_BUTTON_MARGIN
            or Constants.MODAL_NORMAL_BUTTON_MARGIN
        v5.marginBetween = MODAL_CONDENSED_BUTTON_MARGIN

        if not self.props.isQuest then
            v1 = {}
            local v6 = {
                props = {
                    isDisabled = props.isDisabled,
                    onActivated = props.cancelPurchaseActivated,
                    text = a2.ButtonCancel,
                    inputIcon = props.cancelControllerIcon,
                },
            }
            local v7 = {buttonType = ButtonType.PrimarySystem}
            local v8 = {
                isLoading = props.isLoading,
                isDisabled = props.isDisabled,
                isDelayedInput = props.isDelayedInput,
                enableInputDelayed = props.enableInputDelayed,
                delayInputSeconds = props.inputDelaySec,
                onActivated = props.buyItemActivated,
            }
            local LoadingText = if not props.enableInputDelayed then
                a2.BuyRobuxButton
            else
                a2.LoadingText
            v8.text = LoadingText
            v8.inputIcon = props.buyItemControllerIcon
            v7.props = v8
            v1[1] = v6
            v1[2] = v7
        else
            v1 = {
                {
                    props = {
                        isDisabled = props.isDisabled,
                        onActivated = props.cancelPurchaseActivated,
                        text = a2.ButtonCancel,
                        inputIcon = props.cancelControllerIcon,
                    },
                },
            }
        end

        v5.buttons = v1
        v4.buttonStackInfo = v5

        return (createElement(InteractiveAlert, v4))
    end)
end

function v1:renderAlertNewProductDetails(a2)
    -- Line: 451
    -- upvalues: withLocalization (val), withStyle (val), getEnableCondenseRobuxUpsell (val), Constants (val)
    -- upvalues: Roact (val), ProductDetailsNew (val), ProductDetails (val), InteractiveAlert (val)
    -- upvalues: FitFrameVertical (val), normalizeFontFace (val), ButtonType (val)
    -- types: self: table, a2: table
    local props = self.props
    local state = self.state

    return withLocalization({
        InsufficientRobuxTitle = "IAPExperience.RobuxUpsell.Title.InsufficientRobux",
        AdditionalRobux = "IAPExperience.RobuxUpsell.Text.AdditionalRobux",
        WouldYouBuy = "IAPExperience.RobuxUpsell.Text.WouldYouBuy",
        DisclosurePayment = "IAPExperience.RobuxUpsell.Text.DisclosurePayment",
        TermsOfUse = "IAPExperience.RobuxUpsell.Text.TermsOfUse",
        BuyRobuxButton = "IAPExperience.RobuxUpsell.Action.BuyRobuxAndItem",
        ButtonCancel = "IAPExperience.RobuxUpsell.Action.Cancel",
        LoadingText = "IAPExperience.RobuxUpsell.Text.Loading",
        PurchaseNotAvialableForQuest = "IAPExperience.RobuxUpsell.Text.PurchaseNotAvailableOnHeadSet",
        NeedMoreRobux = "IAPExperience.RobuxUpsell.Text.NeedMoreRobux",
        BadgeText = "IAPExperience.RobuxUpsell.Text.PopularItem",
        DisclosureTermsURL = if not self.props.isVng then
            "IAPExperience.RobuxUpsell.Text.DisclosureTermsURL"
        else
            "IAPExperience.RobuxUpsell.Text.VNGDisclosureTermsURL",
    })(function(a1)
        -- Line: 469
        -- upvalues: withStyle (upval), getEnableCondenseRobuxUpsell (upval), state (val), props (val)
        -- upvalues: Constants (upval), Roact (upval), ProductDetailsNew (upval), ProductDetails (upval)
        -- upvalues: InteractiveAlert (upval), FitFrameVertical (upval), self (val), normalizeFontFace (upval)
        -- upvalues: ButtonType (upval)
        -- types: a1: table
        return withStyle(function(a1_2)
            -- Line: 470
            -- upvalues: getEnableCondenseRobuxUpsell (upval), state (upval), props (upval), a1 (val), Constants (upval)
            -- upvalues: Roact (upval), ProductDetailsNew (upval), ProductDetails (upval), InteractiveAlert (upval)
            -- upvalues: FitFrameVertical (upval), self (upval), normalizeFontFace (upval), ButtonType (upval)
            local u185, v1
            local Theme = a1_2.Theme
            local Font = a1_2.Font
            local u15 = Font.BaseSize * Font.Body.RelativeSize

            if getEnableCondenseRobuxUpsell() then
                u15 = state.isCondensed and u15 * 0.9 or u15
            end

            local v2 = props.itemRobuxCost - props.balanceAmount
            local u33 = a1.AdditionalRobux:gsub("{robux}", (utf8.char(57346)) .. (tostring(v2)))
            local v3 = string.format("<font color=\"rgb(%s)\">%s%s</font>", tostring((Color3.new(math.round(Theme.TextEmphasis.Color.R * 255), math.round(Theme.TextEmphasis.Color.G * 255), (math.round(Theme.TextEmphasis.Color.B * 255))))), utf8.char(57346), (tostring(props.robuxPurchaseAmount)))
            local u76 = a1.WouldYouBuy:gsub("{robux}", v3)
            local u81 = string.split(a1.DisclosureTermsURL, "{termsofuse}")
            local TermsOfUse = a1.TermsOfUse

            if props.termsOfUseActivated then
                TermsOfUse = "<u>" .. TermsOfUse .. "</u>"
            end

            local v4 = if not game.GameId then nil else tostring(game.GameId)
            local v5 = if not props.itemProductId then nil else tostring(props.itemProductId)
            local v6 = {
                layoutOrder = 1,
                model = props.model,
                itemIcon = props.itemIcon,
                itemName = props.itemName,
                itemRobuxCost = props.itemRobuxCost,
            }
            v6.itemIconWidth = getEnableCondenseRobuxUpsell()
                and state.isCondensed and Constants.CONDENSED_ICON_SIZE
                or nil
            v6.itemIconHeight = getEnableCondenseRobuxUpsell()
                and state.isCondensed and Constants.CONDENSED_ICON_SIZE
                or nil
            local v7 = false
            local v8 = 0

            if not v4 then end

            if not v7 or not (v8 ~= 0) then
                u185 = Roact.createElement(ProductDetails, v6)
            else
                local v9 = table.clone(v6)
                v9.isPopularItem = v7
                v9.catalogSize = nil
                v9.salesRank = nil
                v9.badgeText = a1.BadgeText
                v9.universeId = v4
                v9.itemProductId = v5
                v9.userVariant = v8
                u185 = Roact.createElement(ProductDetailsNew, v9)
            end

            local createElement = Roact.createElement
            local v10 = {
                screenSize = props.screenSize,
                position = props.position,
                anchorPoint = props.anchorPoint,
                title = a1.NeedMoreRobux,
                middleContent = function()
                    -- Line: 571
                    -- upvalues: Roact (upval), FitFrameVertical (upval), getEnableCondenseRobuxUpsell (upval)
                    -- upvalues: state (upval), Constants (upval), self (upval), u185 (ref), Theme (val)
                    -- upvalues: normalizeFontFace (upval), a1_2 (val), u33 (val), u76 (val), u15 (ref), a1 (upval)
                    -- upvalues: u81 (val), TermsOfUse (ref), props (upval)
                    local v1
                    local createElement = Roact.createElement
                    local v2 = FitFrameVertical
                    local v3 = {
                        BackgroundTransparency = 1,
                        width = UDim.new(1, 0),
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                    local v4 = if not getEnableCondenseRobuxUpsell() then
                        UDim.new(0, Constants.MODAL_NORMAL_CONTENT_PADDING)
                    else
                        UDim.new(0, state.isCondensed and Constants.MODAL_CONDENSED_CONTENT_PADDING or Constants.MODAL_NORMAL_CONTENT_PADDING)
                    v3.contentPadding = v4
                    v3[Roact.Ref] = self.contentRef
                    v3[Roact.Change.AbsoluteSize] = self.changeContentSize
                    v4 = {
                        ProductDetails = u185,
                        SimulateMargin = Roact.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 2,
                                Size = UDim2.new(0, 12, 0, 12),
                            }
                        ),
                        Underline = Roact.createElement(
                            "Frame",
                            {
                                LayoutOrder = 2,
                                BorderSizePixel = 0,
                                BackgroundColor3 = Theme.Divider.Color,
                                BackgroundTransparency = Theme.Divider.Transparency,
                                Size = UDim2.new(1, 0, 0, 1),
                            }
                        ),
                        AdditionalBuyText = Roact.createElement(
                            "TextLabel",
                            {
                                LayoutOrder = 3,
                                BackgroundTransparency = 1,
                                RichText = true,
                                TextWrapped = true,
                                Size = UDim2.new(0, self.state.contentSize.X, 0, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                                FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                                Text = if not self.props.isQuest then u33 .. " " .. u76 else u33,
                                TextSize = u15,
                                TextColor3 = Theme.TextDefault.Color,
                                TextTransparency = Theme.TextDefault.Transparency,
                            }
                        ),
                        Underline2 = Roact.createElement(
                            "Frame",
                            {
                                LayoutOrder = 4,
                                BorderSizePixel = 0,
                                BackgroundColor3 = Theme.Divider.Color,
                                BackgroundTransparency = Theme.Divider.Transparency,
                                Size = UDim2.new(1, 0, 0, 1),
                            }
                        ),
                    }
                    local createElement_6 = Roact.createElement
                    local v5 = {
                        LayoutOrder = 5,
                        BackgroundTransparency = 1,
                        width = UDim.new(1, 0),
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        contentPadding = UDim.new(0, 1),
                    }
                    local v6 = {}
                    local createElement_7 = Roact.createElement
                    local v7 = {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                    }
                    local PurchaseNotAvailableOnHeadSet = if not self.props.isQuest then
                        a1.DisclosurePayment
                    else
                        a1.PurchaseNotAvailableOnHeadSet
                    v7.Text = PurchaseNotAvailableOnHeadSet
                    v7.TextSize = u15
                    v7.TextColor3 = Theme.TextDefault.Color
                    v7.TextTransparency = Theme.TextDefault.Transparency
                    v6.DisclosurePayment = createElement_7("TextLabel", v7)

                    if not self.props.isQuest then
                        local createElement_8 = Roact.createElement
                        v7 = {
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            width = UDim.new(1, 0),
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            contentPadding = UDim.new(0, 1),
                        }
                        local v8 = {
                            BeforeDisclosureText = Roact.createElement(
                                "TextLabel",
                                {
                                    LayoutOrder = 0,
                                    BackgroundTransparency = 1,
                                    AutomaticSize = Enum.AutomaticSize.XY,
                                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                                    Text = u81[1],
                                    TextSize = u15,
                                    TextColor3 = Theme.TextDefault.Color,
                                    TextTransparency = Theme.TextDefault.Transparency,
                                }
                            ),
                        }
                        local createElement_10 = Roact.createElement
                        local v9 = {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            RichText = true,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                            Text = TermsOfUse,
                            TextSize = u15,
                            TextColor3 = Theme.TextDefault.Color,
                            TextTransparency = Theme.TextDefault.Transparency,
                            Selectable = props.termsOfUseActivated ~= nil,
                        }
                        v9[Roact.Event.Activated] = props.termsOfUseActivated
                        v8.TermsOfUse = createElement_10("TextButton", v9)
                        v8.AfterDisclosureText = Roact.createElement(
                            "TextLabel",
                            {
                                LayoutOrder = 2,
                                BackgroundTransparency = 1,
                                AutomaticSize = Enum.AutomaticSize.XY,
                                FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                                Text = u81[2],
                                TextSize = u15,
                                TextColor3 = Theme.TextDefault.Color,
                                TextTransparency = Theme.TextDefault.Transparency,
                            }
                        )
                        v1 = createElement_8(FitFrameVertical, v7, v8)
                    else
                        v1 = nil
                    end

                    v6.DisclosureTermsFrame = v1
                    v4.DisclosureFrame = createElement_6(FitFrameVertical, v5, v6)

                    return createElement(v2, v3, v4)
                end,
            }
            local v11 = {forcedFillDirection = Enum.FillDirection.Vertical}
            local MODAL_CONDENSED_BUTTON_MARGIN = getEnableCondenseRobuxUpsell()
                and state.isCondensed and Constants.MODAL_CONDENSED_BUTTON_MARGIN
                or Constants.MODAL_NORMAL_BUTTON_MARGIN
            v11.marginBetween = MODAL_CONDENSED_BUTTON_MARGIN

            if not self.props.isQuest then
                v1 = {}
                local v12 = {
                    props = {
                        isDisabled = props.isDisabled,
                        onActivated = props.cancelPurchaseActivated,
                        text = a1.ButtonCancel,
                        inputIcon = props.cancelControllerIcon,
                    },
                }
                local v13 = {buttonType = ButtonType.PrimarySystem}
                local v14 = {
                    isLoading = props.isLoading,
                    isDisabled = props.isDisabled,
                    isDelayedInput = props.isDelayedInput,
                    enableInputDelayed = props.enableInputDelayed,
                    delayInputSeconds = props.inputDelaySec,
                    onActivated = props.buyItemActivated,
                }
                local LoadingText = if not props.enableInputDelayed then
                    a1.BuyRobuxButton
                else
                    a1.LoadingText
                v14.text = LoadingText
                v14.inputIcon = props.buyItemControllerIcon
                v13.props = v14
                v1[1] = v12
                v1[2] = v13
            else
                v1 = {
                    {
                        props = {
                            isDisabled = props.isDisabled,
                            onActivated = props.cancelPurchaseActivated,
                            text = a1.ButtonCancel,
                            inputIcon = props.cancelControllerIcon,
                        },
                    },
                }
            end

            v11.buttons = v1
            v10.buttonStackInfo = v11

            return (createElement(InteractiveAlert, v10))
        end)
    end)
end

function v1:renderNewAlert()
    -- Line: 752
    -- upvalues: withLocalization (val), withStyle (val), getEnableCondenseRobuxUpsell (val), Roact (val)
    -- upvalues: InteractiveAlert (val), FitFrameVertical (val), Constants (val), ProductDetails (val)
    -- upvalues: normalizeFontFace (val), ButtonType (val)
    local props = self.props
    local state = self.state

    return withLocalization({
        InsufficientRobuxTitle = "IAPExperience.RobuxUpsell.Title.InsufficientRobux",
        AdditionalRobux = "IAPExperience.RobuxUpsell.Text.AdditionalRobux",
        WouldYouBuy = "IAPExperience.RobuxUpsell.Text.WouldYouBuy",
        DisclosurePayment = "IAPExperience.RobuxUpsell.Text.DisclosurePayment",
        TermsOfUse = "IAPExperience.RobuxUpsell.Text.TermsOfUse",
        BuyRobuxButton = "IAPExperience.RobuxUpsell.Action.BuyRobuxAndItem",
        ButtonCancel = "IAPExperience.RobuxUpsell.Action.Cancel",
        LoadingText = "IAPExperience.RobuxUpsell.Text.Loading",
        PurchaseNotAvialableForQuest = "IAPExperience.RobuxUpsell.Text.PurchaseNotAvailableOnHeadSet",
        NeedMoreRobux = "IAPExperience.RobuxUpsell.Text.NeedMoreRobux",
        BonusBannerV1 = "IAPExperience.RobuxUpsell.Text.BonusBannerV1",
        BonusBannerInfo = "IAPExperience.RobuxUpsell.Text.BonusBannerInfo",
        DisclosureTermsURL = if not self.props.isVng then
            "IAPExperience.RobuxUpsell.Text.DisclosureTermsURL"
        else
            "IAPExperience.RobuxUpsell.Text.VNGDisclosureTermsURL",
    })(function(a1)
        -- Line: 772
        -- upvalues: withStyle (upval), getEnableCondenseRobuxUpsell (upval), state (val), props (val), Roact (upval)
        -- upvalues: InteractiveAlert (upval), FitFrameVertical (upval), Constants (upval), self (val)
        -- upvalues: ProductDetails (upval), normalizeFontFace (upval), ButtonType (upval)
        -- types: a1: table
        return withStyle(function(a1_2)
            -- Line: 773
            -- upvalues: getEnableCondenseRobuxUpsell (upval), state (upval), props (upval), a1 (val), Roact (upval)
            -- upvalues: InteractiveAlert (upval), FitFrameVertical (upval), Constants (upval), self (upval)
            -- upvalues: ProductDetails (upval), normalizeFontFace (upval), ButtonType (upval)
            local v1, v2, v3
            local Theme = a1_2.Theme
            local Font = a1_2.Font
            local u15 = Font.BaseSize * Font.Body.RelativeSize

            if getEnableCondenseRobuxUpsell() then
                u15 = state.isCondensed and u15 * 0.9 or u15
            end

            local u22 = Font.BaseSize * Font.Footer.RelativeSize
            local v4 = props.itemRobuxCost - props.balanceAmount
            local u40 = a1.AdditionalRobux:gsub("{robux}", (utf8.char(57346)) .. (tostring(v4)))
            local v5 = string.format("<font color=\"rgb(%s)\">%s%s</font>", tostring((Color3.new(math.round(Theme.TextEmphasis.Color.R * 255), math.round(Theme.TextEmphasis.Color.G * 255), (math.round(Theme.TextEmphasis.Color.B * 255))))), utf8.char(57346), (tostring(props.robuxPurchaseAmount)))
            local u126 = a1.WouldYouBuy:gsub("{robux}", v5)
            local u88 = string.split(a1.DisclosureTermsURL, "{termsofuse}")
            local TermsOfUse = a1.TermsOfUse

            if props.termsOfUseActivated then
                TermsOfUse = "<u>" .. TermsOfUse .. "</u>"
            end

            local u146 = ""

            if props.robuxPurchaseAmountBeforeBonus ~= nil then
                local v6 = tostring(props.robuxPurchaseAmountBeforeBonus)
                local v7 = tostring(props.robuxPurchaseAmount)
                v1 = (utf8.char(57346)) .. "<s>" .. v6 .. "</s>" .. (utf8.char(57346)) .. v7
                u126 = a1.WouldYouBuy:gsub("{robux}", v1)
                v2 = props.robuxPurchaseAmount - props.robuxPurchaseAmountBeforeBonus
                v3 = (utf8.char(57346)) .. tostring(v2)
                u146 = a1.BonusBannerV1:gsub("{robux}", v3)
            end

            local createElement = Roact.createElement
            v1 = {}
            v1.screenSize = props.screenSize
            v1.position = props.position
            v1.anchorPoint = props.anchorPoint
            v1.title = a1.NeedMoreRobux

            function v1.middleContent()
                -- Line: 830
                -- upvalues: Roact (upval), FitFrameVertical (upval), getEnableCondenseRobuxUpsell (upval)
                -- upvalues: state (upval), Constants (upval), self (upval), ProductDetails (upval), props (upval)
                -- upvalues: Theme (val), normalizeFontFace (upval), a1_2 (val), u40 (val), u126 (ref), u15 (ref)
                -- upvalues: a1 (upval), u22 (val), u88 (val), TermsOfUse (ref)
                local v1
                local createElement = Roact.createElement
                local v2 = FitFrameVertical
                local v3 = {
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Color3.fromRGB(0, 255, 0),
                    width = UDim.new(1, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
                local v4 = if not getEnableCondenseRobuxUpsell() then
                    UDim.new(0, Constants.MODAL_NORMAL_CONTENT_PADDING)
                else
                    UDim.new(0, state.isCondensed and Constants.MODAL_CONDENSED_CONTENT_PADDING or Constants.MODAL_NORMAL_CONTENT_PADDING)
                v3.contentPadding = v4
                v3[Roact.Ref] = self.contentRef
                v3[Roact.Change.AbsoluteSize] = self.changeContentSize
                v4 = {}
                local createElement_2 = Roact.createElement
                local v5 = {
                    layoutOrder = 1,
                    model = props.model,
                    itemIcon = props.itemIcon,
                    itemName = props.itemName,
                    itemRobuxCost = props.itemRobuxCost,
                }
                v5.itemIconWidth = getEnableCondenseRobuxUpsell()
                    and state.isCondensed and Constants.CONDENSED_ICON_SIZE
                    or nil
                v5.itemIconHeight = getEnableCondenseRobuxUpsell()
                    and state.isCondensed and Constants.CONDENSED_ICON_SIZE
                    or nil
                v4.ProductDetails = createElement_2(ProductDetails, v5)
                v4.Underline = Roact.createElement(
                    "Frame",
                    {
                        LayoutOrder = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Theme.Divider.Color,
                        BackgroundTransparency = Theme.Divider.Transparency,
                        Size = UDim2.new(1, 0, 0, 1),
                    }
                )
                v4.AdditionalBuyText = Roact.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 3,
                        BackgroundTransparency = 1,
                        RichText = true,
                        TextWrapped = true,
                        Size = UDim2.new(0, self.state.contentSize.X, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                        Text = if not self.props.isQuest then u40 .. " " .. u126 else u40,
                        TextSize = u15,
                        TextColor3 = Theme.TextDefault.Color,
                        TextTransparency = Theme.TextDefault.Transparency,
                    }
                )
                v4.Underline2 = Roact.createElement(
                    "Frame",
                    {
                        LayoutOrder = 4,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Theme.Divider.Color,
                        BackgroundTransparency = Theme.Divider.Transparency,
                        Size = UDim2.new(1, 0, 0, 1),
                    }
                )
                local createElement_6 = Roact.createElement
                v5 = {
                    LayoutOrder = 5,
                    BackgroundTransparency = 1,
                    width = UDim.new(1, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    contentPadding = UDim.new(0, 1),
                }
                local v6 = {}
                local createElement_7 = Roact.createElement
                local v7 = {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                }
                local PurchaseNotAvailableOnHeadSet = if not self.props.isQuest then
                    a1.DisclosurePayment
                else
                    a1.PurchaseNotAvailableOnHeadSet
                v7.Text = PurchaseNotAvailableOnHeadSet
                v7.TextSize = u22
                v7.TextColor3 = Theme.TextDefault.Color
                v7.TextTransparency = Theme.TextDefault.Transparency
                v6.DisclosurePayment = createElement_7("TextLabel", v7)

                if not self.props.isQuest then
                    local createElement_8 = Roact.createElement
                    v7 = {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        width = UDim.new(1, 0),
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        contentPadding = UDim.new(0, 1),
                    }
                    local v8 = {
                        BeforeDisclosureText = Roact.createElement(
                            "TextLabel",
                            {
                                LayoutOrder = 0,
                                BackgroundTransparency = 1,
                                AutomaticSize = Enum.AutomaticSize.XY,
                                FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                                Text = u88[1],
                                TextSize = u22,
                                TextColor3 = Theme.TextDefault.Color,
                                TextTransparency = Theme.TextDefault.Transparency,
                            }
                        ),
                    }
                    local createElement_10 = Roact.createElement
                    local v9 = {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        RichText = true,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                        Text = TermsOfUse,
                        TextSize = u22,
                        TextColor3 = Theme.TextDefault.Color,
                        TextTransparency = Theme.TextDefault.Transparency,
                        Selectable = props.termsOfUseActivated ~= nil,
                    }
                    v9[Roact.Event.Activated] = props.termsOfUseActivated
                    v8.TermsOfUse = createElement_10("TextButton", v9)
                    v8.AfterDisclosureText = Roact.createElement(
                        "TextLabel",
                        {
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                            Text = u88[2],
                            TextSize = u22,
                            TextColor3 = Theme.TextDefault.Color,
                            TextTransparency = Theme.TextDefault.Transparency,
                        }
                    )
                    v1 = createElement_8(FitFrameVertical, v7, v8)
                else
                    v1 = nil
                end

                v6.DisclosureTermsFrame = v1
                v4.DisclosureFrame = createElement_6(FitFrameVertical, v5, v6)

                return createElement(v2, v3, v4)
            end

            v2 = {}
            v2.forcedFillDirection = Enum.FillDirection.Vertical
            local MODAL_CONDENSED_BUTTON_MARGIN = getEnableCondenseRobuxUpsell()
                and state.isCondensed and Constants.MODAL_CONDENSED_BUTTON_MARGIN
                or Constants.MODAL_NORMAL_BUTTON_MARGIN
            v2.marginBetween = MODAL_CONDENSED_BUTTON_MARGIN

            if not self.props.isQuest then
                v3 = {}
                local v8 = {
                    props = {
                        isDisabled = props.isDisabled,
                        onActivated = props.cancelPurchaseActivated,
                        text = a1.ButtonCancel,
                        inputIcon = props.cancelControllerIcon,
                    },
                }
                local v9 = {buttonType = ButtonType.PrimarySystem}
                local v10 = {
                    isLoading = props.isLoading,
                    isDisabled = props.isDisabled,
                    isDelayedInput = props.isDelayedInput,
                    enableInputDelayed = props.enableInputDelayed,
                    delayInputSeconds = props.inputDelaySec,
                    onActivated = props.buyItemActivated,
                }
                local LoadingText = if not props.enableInputDelayed then
                    a1.BuyRobuxButton
                else
                    a1.LoadingText
                v10.text = LoadingText
                v10.inputIcon = props.buyItemControllerIcon
                v9.props = v10
                v3[1] = v8
                v3[2] = v9
            else
                v3 = {
                    {
                        props = {
                            isDisabled = props.isDisabled,
                            onActivated = props.cancelPurchaseActivated,
                            text = a1.ButtonCancel,
                            inputIcon = props.cancelControllerIcon,
                        },
                    },
                }
            end

            v2.buttons = v3
            v1.buttonStackInfo = v2

            function v1.footerContent() -- Line: 1006; upvalues: self (upval), a1_2 (val), u146 (ref), a1 (upval)
                return self:renderFooterExperiment(a1_2, u146, a1.BonusBannerInfo)
            end

            return (createElement(InteractiveAlert, v1))
        end)
    end)
end

function v1:renderFooterExperiment(a2, a3, a4)
    -- Line: 1014
    -- upvalues: Colors (val), Roact (val), FitFrameVertical (val), normalizeFontFace (val)
    -- upvalues: FFlagLowCogsBannerInfoIcon (val), InfoIconWithTooltip (val)
    local Font = a2.Font
    local Flint = Colors.Flint

    if a3 == "" then
        return nil
    end

    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        width = UDim.new(1, 0),
        margin = {top = 0, bottom = -24, left = -24, right = -24},
    }
    v1[Roact.Ref] = self.footerRef
    v1[Roact.Change.AbsoluteSize] = self.changeFooterSize

    return createElement(
        FitFrameVertical,
        v1,
        {
            Banner = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Image = "rbxasset://textures/ui/BottomRoundedRect8px.png",
                    ImageColor3 = Color3.fromRGB(239, 215, 140),
                    Size = UDim2.new(1, 0, 0, 40),
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(8, 0, 24, 16),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    BannerContent = Roact.createElement(
                        FitFrameVertical,
                        {
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            width = UDim.new(1, 0),
                            margin = {top = 12, bottom = 0, left = 0, right = 0},
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        },
                        {
                            BonusBefore = Roact.createElement(
                                "TextLabel",
                                {
                                    LayoutOrder = 1,
                                    BackgroundTransparency = 1,
                                    RichText = true,
                                    TextWrapped = true,
                                    AutomaticSize = Enum.AutomaticSize.XY,
                                    FontFace = normalizeFontFace(a2.Tokens.Typography.CaptionSmall.Font),
                                    Text = a3,
                                    TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                                    TextColor3 = Flint,
                                }
                            ),
                            InfoIcon = if not FFlagLowCogsBannerInfoIcon then
                                nil
                            else
                                InfoIconWithTooltip({
                                    layoutOrder = 2,
                                    text = a4,
                                    color = Flint,
                                    eventActivated = self.bonusBannerInfoIconStateChange,
                                }),
                        }
                    ),
                }
            ),
        }
    )
end

return v1