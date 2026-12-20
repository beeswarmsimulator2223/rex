-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Subscription.SubscriptionPurchasePrompt
-- Decompile time: 18.55 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local UrlBuilder = require(Parent_2.UrlBuilder).UrlBuilder
local NavigateDown = require(Parent_2.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent_2.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent_2.RobloxAppNavigation).NavigationCommands
local useDispatch = require(Parent_2.RoactUtils).Hooks.RoactRodux.useDispatch
local AppPage = require(Parent_2.RobloxAppEnums).AppPage
local VerifiedBadges = require(Parent_2.VerifiedBadges)
local React = require(Parent_2.React)
local GetTextSize = require(Parent_2.Style).GetTextSize
local UIBlox = require(Parent_2.UIBlox)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local getPartialPageModalMiddleContentWidth = UIBlox.App.Dialog.Modal.getPartialPageModalMiddleContentWidth
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local withStyle = UIBlox.Style.withStyle
local Foundation = require(Parent_2.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Enums = Foundation.Enums
local getIconRichText = Foundation.Utility.getIconRichText
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useTokens = Foundation.Hooks.useTokens
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local SubscriptionTitle = require(Parent.Subscription.SubscriptionTitle)
local FFlagHideDevSubsPriceIfSubscribed = require(Parent.Parent.SharedFlags).FFlagHideDevSubsPriceIfSubscribed
local FFlagEnableDevSubsFastFollowFixes = require(Parent.Parent.SharedFlags).FFlagEnableDevSubsFastFollowFixes

local function generateTestmodeDisclaimer(a1, a2, a3, a4, a5)
    -- Line: 86
    -- upvalues: GetTextSize (val), React (val), normalizeFontFace (val)
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0, 16),
            Size = UDim2.new(1, -48, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            DisclaimerText = React.createElement(
                "TextLabel",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    TextSize = 12,
                    Size = UDim2.new(
                        1,
                        0,
                        0,
                        GetTextSize(
                            a1,
                            12,
                            a5.Typography.CaptionSmall.Font,
                            Vector2.new(a4, (1 / 0)),
                            {addTemporaryPadding = false}
                        ).Y
                            + 2
                    ),
                    FontFace = normalizeFontFace(a5.Typography.CaptionSmall.Font),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Text = a1,
                    TextColor3 = a3.TextDefault.Color,
                }
            ),
        }
    )
end

local function generatePromptText(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 125
    -- upvalues: React (val), normalizeFontFace (val), GetTextSize (val)
    local createElement = React.createElement
    local v1 = {
        LayoutOrder = a6 or 2,
        BackgroundTransparency = 1,
        Size = UDim2.new(0, a4, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        TextXAlignment = Enum.TextXAlignment.Left,
        FontFace = normalizeFontFace(a7.Typography.BodyLarge.Font),
        Text = a1.description,
        TextSize = 16,
        TextWrapped = true,
        TextColor3 = a3.TextDefault.Color,
        TextTransparency = a3.TextDefault.Transparency,
        RichText = true,
    }

    v1[React.Change.AbsoluteSize] = function(a1) -- Line: 147; upvalues: GetTextSize (upval), a7 (val), a5 (val)
        a5(
            GetTextSize(
                a1.Text,
                a1.TextSize,
                a7.Typography.BodyLarge.Font,
                Vector2.new(a1.AbsoluteSize.X, (1 / 0)),
                {addTemporaryPadding = false}
            ).Y
        )
    end

    return createElement("TextLabel", v1)
end

local function createSubscribeButtonStacks(a1, a2) -- Line: 162; upvalues: ButtonType (val); types: a1: table
    if a1.disablePurchase then
        return {
            {
                buttonType = ButtonType.PrimarySystem,
                props = {
                    isDisabled = true,
                    layoutOrder = 0,
                    onActivated = function() -- Line: 168
                    end,
                    text = a1.disablePurchaseText,
                },
            },
        }
    end

    if a1.secondaryPaymentMethod ~= nil and a1.secondaryPaymentMethod ~= "" then
        local subscribeWithCreditDebitCard = nil

        if a1.primaryPaymentMethod == "Stripe" then
            subscribeWithCreditDebitCard = a2.subscribeWithCreditDebitCard
        elseif a1.primaryPaymentMethod == "CreditBalance" then
            subscribeWithCreditDebitCard = a2.subscribeWithRobloxCredit
        end

        return {
            {
                buttonType = ButtonType.PrimarySystem,
                props = {
                    layoutOrder = 0,
                    onActivated = function() -- Line: 203; upvalues: a1 (val)
                        a1.purchaseSubscriptionActivated(a1.primaryPaymentMethod)
                    end,
                    text = subscribeWithCreditDebitCard,
                },
            },
            {
                buttonType = ButtonType.Secondary,
                props = {
                    layoutOrder = 1,
                    onActivated = function() -- Line: 213; upvalues: a1 (val)
                        a1.purchaseSubscriptionActivated(a1.secondaryPaymentMethod)
                    end,
                    text = a2.payAnotherWay,
                },
            },
        }
    end

    return {
        {
            buttonType = ButtonType.PrimarySystem,
            props = {
                layoutOrder = 0,
                onActivated = function() -- Line: 182; upvalues: a1 (val)
                    a1.purchaseSubscriptionActivated(a1.primaryPaymentMethod)
                end,
                text = a2.subscribe,
            },
        },
    }
end

local function generateDisclosure(a1, a2) -- Line: 223; upvalues: React (val), View (val), Text (val)
    local v1 = string.split(a1.DisclosureTermsURL, " {termsofuse} ")
    return React.createElement(
        View,
        {
            tag = "row wrap auto-y align-y-center align-x-center size-full-0 gap-xsmall padding-x-xsmall padding-bottom-xsmall",
        },
        {
            DisclosurePayment = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "auto-xy text-body content-default text-align-x-left content-muted text-caption-small",
                    Text = a1.DisclosurePayment,
                }
            ),
            BeforeText = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-body content-default text-align-x-left content-muted text-caption-small",
                    Text = v1[1],
                }
            ),
            TextLink = React.createElement(
                Text,
                {
                    LayoutOrder = 3,
                    RichText = true,
                    tag = "auto-xy text-body content-default text-align-x-left content-muted text-caption-small",
                    Text = "<u>" .. a1.TermsOfUse .. "</u>",
                    onActivated = a2,
                }
            ),
            AfterText = React.createElement(
                Text,
                {
                    LayoutOrder = 4,
                    tag = "auto-xy text-body content-default text-align-x-left content-muted text-caption-small",
                    Text = v1[2],
                }
            ),
        }
    )
end

local function renderNewModalDesign(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 256
    -- upvalues: VerifiedBadges (val), getIconRichText (val), Enums (val), React (val), PartialPageModal (val)
    -- upvalues: createSubscribeButtonStacks (val), generateTestmodeDisclaimer (val)
    -- upvalues: FFlagEnableDevSubsFastFollowFixes (val), generateDisclosure (val), ImageSetLabel (val), View (val)
    -- upvalues: Text (val), FFlagHideDevSubsPriceIfSubscribed (val), Foundation (val), generatePromptText (val)
    -- types: a1: table
    local v1

    if not a1.creatorName then
        v1 = nil
    else
        local creatorName = a1.creatorName
        v1 = creatorName
            .. " " .. (a1.creatorVerified and VerifiedBadges.emoji.verified or "")
    end

    local v2 = (if not a1.isRobuxSubscription then
        ""
    else
        (getIconRichText(Enums.IconName.Robux)) .. " ")
        .. a1.displayPrice .. a1.period
    local createElement = React.createElement
    local v3 = {screenSize = a1.screenSize, contentPadding = UDim.new(0, 24)}
    v3.buttonStackProps = {
        buttonHeight = 48,
        buttons = createSubscribeButtonStacks(a1, a2),
        forcedFillDirection = Enum.FillDirection.Vertical,
    }
    v3.onCloseClicked = a1.cancelPurchaseActivated

    function v3.footerContent()
        -- Line: 282
        -- upvalues: a1 (val), generateTestmodeDisclaimer (upval), a2 (val), a4 (val), a3 (val), a5 (val), a9 (val)
        -- upvalues: FFlagEnableDevSubsFastFollowFixes (upval), generateDisclosure (upval), a7 (val)
        if a1.isTestingMode then
            return generateTestmodeDisclaimer(a2.footerText, a4, a3, a5, a9)
        end

        if FFlagEnableDevSubsFastFollowFixes then
            return nil
        end

        return generateDisclosure(a2, a7)
    end

    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v6 = {}
    local createElement_3 = React.createElement
    local v7 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        BorderSizePixel = 0,
        ZIndex = 2,
        Selectable = false,
        Size = UDim2.new(1, 0, 0, (math.min(a6, a1.screenSize.Y - 240))),
    }
    v7.ScrollingEnabled = a1.screenSize.Y - 240 < a6
    v7.ScrollBarThickness = if not (a1.screenSize.Y - 240 < a6) then nil else 5
    v7.ScrollingDirection = Enum.ScrollingDirection.Y
    v7.CanvasSize = UDim2.new(1, 0, 0, a6)
    local v8 = {
        Padding = React.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, 24), PaddingBottom = UDim.new(0, 24)}
        ),
    }
    v8.Layout = React.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0, 24),
        }
    )
    v8.HeroImage = React.createElement(
        ImageSetLabel,
        {
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 150, 0, 150),
            ScaleType = Enum.ScaleType.Fit,
            Image = a1.itemIcon,
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 12)}
            ),
        }
    )
    local createElement_8 = React.createElement
    local v9 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                Padding = UDim.new(0, 4),
            }
        ),
    }
    v9.SubscriptionName = React.createElement(
        Text,
        {
            LayoutOrder = 1,
            tag = "auto-xy content-emphasis text-align-x-left",
            Text = a1.name,
            fontStyle = a9.Typography.HeadingSmall,
        }
    )
    v9.CreatorName = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "auto-xy content-default text-align-x-left",
            Text = v1,
            fontStyle = a9.Typography.TitleLarge,
        }
    )
    v9.PriceRow = if not a1.disablePurchase then
        React.createElement(
            Text,
            {
                LayoutOrder = 3,
                RichText = true,
                tag = "auto-xy content-emphasis text-align-x-left",
                Text = v2,
                fontStyle = a9.Typography.TitleLarge,
            }
        )
    else
        if FFlagHideDevSubsPriceIfSubscribed then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 3,
                    RichText = true,
                    tag = "auto-xy content-emphasis text-align-x-left",
                    Text = v2,
                    fontStyle = a9.Typography.TitleLarge,
                }
            )
    v8.AttributionSection = createElement_8(
        View,
        {LayoutOrder = 1, tag = "auto-xy col align-x-start size-full-0"},
        v9
    )
    v8.ActionButtonsRow = React.createElement(
        View,
        {LayoutOrder = 2, tag = "row gap-small auto-y size-full-0 align-x-left"},
        {
            ShareButton = if not a1.onShare then
                nil
            else
                React.createElement(
                    Foundation.Chip,
                    {
                        LayoutOrder = 1,
                        text = a2.shareText,
                        leading = {iconName = Enums.IconName.ArrowThickToRight},
                        size = Enums.ChipSize.Small,
                        onActivated = a1.onShare,
                    }
                ),
            ReportButton = if not a1.onReport then
                nil
            else
                React.createElement(
                    Foundation.Chip,
                    {
                        LayoutOrder = 2,
                        text = a2.reportText,
                        leading = {iconName = Enums.IconName.Flag},
                        size = Enums.ChipSize.Small,
                        onActivated = a1.onReport,
                    }
                ),
        }
    )
    v8[1] = generatePromptText(a1, a4, a3, a5, a8, 3, a9)
    v6.PromptScroll = createElement_3("ScrollingFrame", v7, v8)
    v4[1] = createElement_2("Frame", v5, v6)

    return createElement(PartialPageModal, v3, v4)
end

return function(a1)
    -- Line: 394
    -- upvalues: React (val), useDispatch (val), useTokens (val), UrlBuilder (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val), SubscriptionTitle (val)
    -- upvalues: MultiTextLocalizer (val), withStyle (val), getPartialPageModalMiddleContentWidth (val)
    -- upvalues: renderNewModalDesign (val), PartialPageModal (val), createSubscribeButtonStacks (val)
    -- upvalues: generateTestmodeDisclaimer (val), FFlagEnableDevSubsFastFollowFixes (val), generateDisclosure (val)
    -- upvalues: generatePromptText (val)
    -- types: a1: table
    local u4, u5 = React.useState(0)
    local u7 = useDispatch()
    local u9 = useTokens()

    local function openTermsOfUse()
        -- Line: 399
        -- upvalues: UrlBuilder (upval), AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
        -- upvalues: u7 (val), NavigateDown (upval)
        local v1 = UrlBuilder.static.about.terms()
        local v2 = {name = AppPage.GenericWebPage, detail = v1}

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v2))
            return
        end

        u7(NavigateDown(v2))
    end

    local function calculatePromptHeight(a1_2) -- Line: 412; upvalues: a1 (val), u5 (val), SubscriptionTitle (upval)
        if a1.shouldUseNewModalDesign then
            u5(338 + a1_2 + 24)
            return
        end

        u5(24 + SubscriptionTitle:getTitleHeight(a1.screenSize.Y - 240) + 24 + a1_2)
    end

    return React.createElement(
        MultiTextLocalizer,
        {
            keys = {
                titleText = {key = "IAPExperience.SubscriptionPurchasePrompt.Label.GetSubscription"},
                subscribe = {key = "Feature.Subscription.Action.Subscribe"},
                subscribeWithCreditDebitCard = {key = "Feature.Subscription.Action.SubscribeWithCreditDebitCard"},
                subscribeWithRobloxCredit = {key = "Feature.Subscription.Action.SubscribeWithRobloxCredit"},
                payAnotherWay = {key = "Feature.Subscription.Action.SubscribePayAnotherWay"},
                footerText = {key = "IAPExperience.SubscriptionPurchasePrompt.Label.TestFlowDisclaimer"},
                DisclosurePayment = {key = "IAPExperience.RobuxUpsell.Text.DisclosurePayment"},
                DisclosureTermsURL = {key = "IAPExperience.RobuxUpsell.Text.DisclosureTermsURL"},
                TermsOfUse = {key = "IAPExperience.RobuxUpsell.Text.TermsOfUse"},
                shareText = {key = "Feature.SocialShare.Action.Share"},
                reportText = {key = "Feature.GameDetails.Action.Report"},
            },
            render = function(a1_2)
                -- Line: 449
                -- upvalues: withStyle (upval), getPartialPageModalMiddleContentWidth (upval), a1 (val)
                -- upvalues: renderNewModalDesign (upval), u4 (val), openTermsOfUse (val), calculatePromptHeight (val)
                -- upvalues: u9 (val), React (upval), PartialPageModal (upval), createSubscribeButtonStacks (upval)
                -- upvalues: generateTestmodeDisclaimer (upval), FFlagEnableDevSubsFastFollowFixes (upval)
                -- upvalues: generateDisclosure (upval), SubscriptionTitle (upval), generatePromptText (upval)
                return withStyle(function(a1_3)
                    -- Line: 450
                    -- upvalues: getPartialPageModalMiddleContentWidth (upval), a1 (upval), renderNewModalDesign (upval)
                    -- upvalues: a1_2 (val), u4 (upval), openTermsOfUse (upval), calculatePromptHeight (upval)
                    -- upvalues: u9 (upval), React (upval), PartialPageModal (upval)
                    -- upvalues: createSubscribeButtonStacks (upval), generateTestmodeDisclaimer (upval)
                    -- upvalues: FFlagEnableDevSubsFastFollowFixes (upval), generateDisclosure (upval)
                    -- upvalues: SubscriptionTitle (upval), generatePromptText (upval)
                    local Theme = a1_3.Theme
                    local Font = a1_3.Font
                    local u7 = getPartialPageModalMiddleContentWidth(a1.screenSize.X)

                    if a1.shouldUseNewModalDesign then
                        return renderNewModalDesign(a1, a1_2, Theme, Font, u7, u4, openTermsOfUse, calculatePromptHeight, u9)
                    end

                    local createElement = React.createElement
                    local v1 = PartialPageModal
                    local v2 = {
                        title = a1_2.titleText,
                        screenSize = a1.screenSize,
                        contentPadding = UDim.new(0, 24),
                        buttonStackProps = {
                            buttonHeight = 48,
                            buttons = createSubscribeButtonStacks(a1, a1_2),
                            forcedFillDirection = Enum.FillDirection.Vertical,
                        },
                        onCloseClicked = a1.cancelPurchaseActivated,
                        footerContent = function()
                            -- Line: 479
                            -- upvalues: a1 (upval), generateTestmodeDisclaimer (upval), a1_2 (upval), Font (val)
                            -- upvalues: Theme (val), u7 (val), u9 (upval), FFlagEnableDevSubsFastFollowFixes (upval)
                            -- upvalues: generateDisclosure (upval), openTermsOfUse (upval)
                            if a1.isTestingMode then
                                return generateTestmodeDisclaimer(a1_2.footerText, Font, Theme, u7, u9)
                            end

                            if FFlagEnableDevSubsFastFollowFixes then
                                return nil
                            end

                            return generateDisclosure(a1_2, openTermsOfUse)
                        end,
                    }
                    local v3 = {}
                    local createElement_2 = React.createElement
                    local v4 = {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    }
                    local v5 = {}
                    local createElement_3 = React.createElement
                    local v6 = {
                        BackgroundTransparency = 1,
                        LayoutOrder = 3,
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        Selectable = false,
                        Size = UDim2.new(1, 0, 0, (math.min(u4, a1.screenSize.Y - 240))),
                    }
                    local v7 = u4
                    v6.ScrollingEnabled = a1.screenSize.Y - 240 < v7
                    v7 = u4
                    v6.ScrollBarThickness = if not (a1.screenSize.Y - 240 < v7) then nil else 5
                    v6.ScrollingDirection = Enum.ScrollingDirection.Y
                    v6.CanvasSize = UDim2.new(1, 0, 0, u4)
                    v5.PromptScroll = createElement_3(
                        "ScrollingFrame",
                        v6,
                        {
                            Padding = React.createElement(
                                "UIPadding",
                                {
                                    PaddingTop = UDim.new(0, 24),
                                    PaddingBottom = UDim.new(0, 24),
                                }
                            ),
                            Layout = React.createElement(
                                "UIListLayout",
                                {
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    Padding = UDim.new(0, 24),
                                }
                            ),
                            SubscriptionTitleSection = React.createElement(
                                SubscriptionTitle,
                                {
                                    layoutOrder = 2,
                                    subscriptionProviderName = a1.subscriptionProviderName,
                                    name = a1.name,
                                    displayPrice = a1.displayPrice,
                                    period = a1.period,
                                    disclaimerText = a1.disclaimerText,
                                    contentHeight = a1.screenSize.Y - 240,
                                    itemIcon = a1.itemIcon,
                                }
                            ),
                            generatePromptText(a1, Font, Theme, u7, calculatePromptHeight, 2, u9),
                        }
                    )
                    v3[1] = createElement_2("Frame", v4, v5)

                    return createElement(v1, v2, v3)
                end)
            end,
        }
    )
end