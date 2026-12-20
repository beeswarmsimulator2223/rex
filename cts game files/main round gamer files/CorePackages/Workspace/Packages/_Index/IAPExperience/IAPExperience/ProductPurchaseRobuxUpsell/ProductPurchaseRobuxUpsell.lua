-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.ProductPurchaseRobuxUpsell
-- Decompile time: 17.73 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent_2.AppLocales).Localization
local LocalizationProvider = require(Parent_2.Localization).LocalizationProvider
local withLocalization = require(Parent_2.Localization).withLocalization
local RoactFitComponents = require(Parent_2.RoactFitComponents)
local FitFrameVertical = RoactFitComponents.FitFrameVertical
local FitTextLabel = RoactFitComponents.FitTextLabel
local UIBlox = require(Parent_2.UIBlox)
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local IconSize = UIBlox.App.Constant.IconSize
local withStyle = UIBlox.Core.Style.withStyle
local Colors = require(Parent_2.Style).Colors
local FFlagLowCogsBannerInfoIcon = require(Parent.Flags.FFlagLowCogsBannerInfoIcon)
local InfoIconWithTooltip = require(Parent.Generic.InfoIconWithTooltip)
local SharedFlags = require(Parent_2.SharedFlags)
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local ProductDetails = require(Parent_3.ProductDetails)
local u82 = Images["icons/common/robux"]
local v1 = Roact.Component:extend(script.Name)
local FFlagIntroduceMetricsLegacyUpsell = require(Parent.Flags.FFlagIntroduceMetricsLegacyUpsell)
local default = require(Parent_2.LoggingProtocol).default
local LegacyUpsellCounter = require(Parent.Generic.Events.LegacyUpsellCounter)
local logger = require(Parent.Utility.logger)
v1.validateProps = t.strictInterface({
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    screenSize = t.Vector2,
    isLoading = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    isDelayedInput = t.optional(t.boolean),
    enableInputDelayed = t.optional(t.boolean),
    model = t.optional(t.table),
    itemIcon = t.table,
    itemName = t.string,
    itemRobuxCost = t.number,
    robuxPurchaseAmount = t.number,
    robuxPurchaseAmountBeforeBonus = t.optional(t.number),
    balanceAmount = t.number,
    buyItemControllerIcon = t.optional(t.table),
    cancelControllerIcon = t.optional(t.table),
    buyItemActivated = t.callback,
    cancelPurchaseActivated = t.callback,
    isLuobu = t.optional(t.boolean),
    isVng = t.optional(t.boolean),
})
v1.defaultProps = {
    isLoading = false,
    isDisabled = false,
    isDelayedInput = false,
    enableInputDelayed = false,
    isLuobu = false,
    anchorPoint = Vector2.new(0.5, 0.5),
    position = UDim2.new(0.5, 0, 0.5, 0),
}

function v1.init(a1) -- Line: 91; upvalues: Roact (val)
    a1.contentRef = Roact.createRef()
    a1.footerRef = Roact.createRef()
    a1.state = {contentSize = Vector2.new(0, 0), footerSize = Vector2.new(0, 0)}

    function a1.changeContentSize(a1_2) -- Line: 99; upvalues: a1 (val)
        if a1.state.contentSize ~= a1_2.AbsoluteSize then
            a1:setState({contentSize = a1_2.AbsoluteSize})
        end
    end

    function a1.changeFooterSize(a1_2) -- Line: 107; upvalues: a1 (val)
        if a1.state.footerSize ~= a1_2.AbsoluteSize then
            a1:setState({footerSize = a1_2.AbsoluteSize})
        end
    end
end

function v1.didMount(a1)
    -- Line: 116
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
    -- Line: 125
    -- upvalues: SharedFlags (val), Roact (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), MultiTextLocalizer (val)
    local v1 = if not a1.props.isLuobu then
        "IAPExperience.RobuxUpsell.Text.BuyRobuxQuestion"
    else
        "IAPExperience.RobuxUpsell.Text.BuyRobuxQuestionWithWarning"
    local v2 = if not a1.props.isVng then
        "IAPExperience.RobuxUpsell.Text.DisclosureTerms"
    else
        "IAPExperience.RobuxUpsell.Text.VNGDisclosureTerms"

    if SharedFlags.FFlagLowCogsBannerExperiment then
        return Roact.createElement(
            LocalizationProvider,
            {localization = Localization.new(LocalizationService.RobloxLocaleId)},
            {Alert = a1:renderNewAlert()}
        )
    end

    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                InsufficientFundsTitle = {key = "IAPExperience.RobuxUpsell.Title.InsufficientFunds"},
                BuyRobuxQuestion = {key = v1},
                DisclosurePayment = {key = "IAPExperience.RobuxUpsell.Text.DisclosurePayment"},
                DisclosureTerms = {key = v2},
                RemainingBalance = {key = "IAPExperience.RobuxUpsell.Text.RemainingBalance"},
                BuyRobuxButton = {key = "IAPExperience.RobuxUpsell.Action.BuyRobux"},
                ButtonCancel = {key = "IAPExperience.RobuxUpsell.Action.Cancel"},
                LoadingText = {key = "IAPExperience.RobuxUpsell.Text.Loading"},
            },
            render = function(a1_2) -- Line: 170; upvalues: a1 (val)
                return a1:renderAlert(a1_2)
            end,
        }
    )
end

function v1.renderAlert(a1, a2)
    -- Line: 176
    -- upvalues: withStyle (val), Roact (val), InteractiveAlert (val), FitFrameVertical (val), ProductDetails (val)
    -- upvalues: FitTextLabel (val), ImageSetLabel (val), u82 (val), ButtonType (val), IconSize (val)
    return withStyle(function(a1_2)
        -- Line: 177
        -- upvalues: a1 (val), Roact (upval), InteractiveAlert (upval), a2 (val), FitFrameVertical (upval)
        -- upvalues: ProductDetails (upval), FitTextLabel (upval), ImageSetLabel (upval), u82 (upval)
        -- upvalues: ButtonType (upval), IconSize (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local v1 = a1.props.balanceAmount or 0
        local v2 = a1.props.robuxPurchaseAmount or 0
        local itemRobuxCost = a1.props.itemRobuxCost
        local u16 = v1 + v2 - (itemRobuxCost or 0)

        return Roact.createElement(
            InteractiveAlert,
            {
                screenSize = a1.props.screenSize,
                position = a1.props.position,
                anchorPoint = a1.props.anchorPoint,
                title = a2.InsufficientFundsTitle,
                middleContent = function()
                    -- Line: 192
                    -- upvalues: Roact (upval), FitFrameVertical (upval), a1 (upval), ProductDetails (upval)
                    -- upvalues: Theme (val), FitTextLabel (upval), Font (val), a2 (upval), ImageSetLabel (upval)
                    -- upvalues: u82 (upval)
                    local createElement = Roact.createElement
                    local v1 = FitFrameVertical
                    local v2 = {
                        BackgroundTransparency = 1,
                        width = UDim.new(1, 0),
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        contentPadding = UDim.new(0, 15),
                    }
                    v2[Roact.Ref] = a1.contentRef
                    v2[Roact.Change.AbsoluteSize] = a1.changeContentSize

                    return createElement(
                        v1,
                        v2,
                        {
                            ItemDetails = Roact.createElement(
                                ProductDetails,
                                {
                                    layoutOrder = 1,
                                    model = a1.props.model,
                                    itemIcon = a1.props.itemIcon,
                                    itemName = a1.props.itemName,
                                    itemRobuxCost = a1.props.itemRobuxCost,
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
                            ConfirmationFrame = Roact.createElement(
                                FitFrameVertical,
                                {
                                    LayoutOrder = 3,
                                    BackgroundTransparency = 1,
                                    width = UDim.new(1, 0),
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    contentPadding = UDim.new(0, 1),
                                },
                                {
                                    WouldYouLikeText = Roact.createElement(
                                        FitTextLabel,
                                        {
                                            LayoutOrder = 1,
                                            BackgroundTransparency = 1,
                                            TextWrapped = true,
                                            width = FitTextLabel.Width.FitToText,
                                            maximumWidth = a1.state.contentSize.X * 0.8,
                                            Font = Font.Body.Font,
                                            Text = a2.BuyRobuxQuestion,
                                            TextSize = Font.BaseSize * Font.Body.RelativeSize,
                                            TextColor3 = Theme.TextDefault.Color,
                                        }
                                    ),
                                    RobuxIcon = Roact.createElement(
                                        ImageSetLabel,
                                        {
                                            LayoutOrder = 2,
                                            BackgroundTransparency = 1,
                                            Position = UDim2.new(0, 5, 0, 5),
                                            Size = UDim2.new(0, 24, 0, 24),
                                            ScaleType = Enum.ScaleType.Stretch,
                                            Image = u82,
                                            ImageColor3 = Theme.IconEmphasis.Color,
                                            ImageTransparency = Theme.IconEmphasis.Transparency,
                                        }
                                    ),
                                    RemainingRobux = Roact.createElement(
                                        FitTextLabel,
                                        {
                                            LayoutOrder = 3,
                                            BackgroundTransparency = 1,
                                            width = FitTextLabel.Width.FitToText,
                                            Font = Font.Body.Font,
                                            Text = tostring(a1.props.robuxPurchaseAmount),
                                            TextSize = Font.BaseSize * Font.Body.RelativeSize,
                                            TextColor3 = Theme.TextEmphasis.Color,
                                        }
                                    ),
                                }
                            ),
                            DisclosureFrame = Roact.createElement(
                                FitFrameVertical,
                                {
                                    LayoutOrder = 4,
                                    BackgroundTransparency = 1,
                                    width = UDim.new(1, 0),
                                    FillDirection = Enum.FillDirection.Vertical,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    contentPadding = UDim.new(0, 1),
                                },
                                {
                                    DisclosurePayment = Roact.createElement(
                                        FitTextLabel,
                                        {
                                            LayoutOrder = 1,
                                            BackgroundTransparency = 1,
                                            TextWrapped = true,
                                            width = FitTextLabel.Width.FitToText,
                                            Font = Font.Footer.Font,
                                            Text = a2.DisclosurePayment,
                                            TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                                            TextColor3 = Theme.TextDefault.Color,
                                        }
                                    ),
                                    DisclosureTerms = Roact.createElement(
                                        FitTextLabel,
                                        {
                                            LayoutOrder = 2,
                                            BackgroundTransparency = 1,
                                            width = FitTextLabel.Width.FitToText,
                                            Font = Font.Footer.Font,
                                            Text = a2.DisclosureTerms,
                                            TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                                            TextColor3 = Theme.TextDefault.Color,
                                        }
                                    ),
                                }
                            ),
                        }
                    )
                end,
                buttonStackInfo = {
                    buttons = {
                        {
                            props = {
                                isDisabled = a1.props.isDisabled,
                                onActivated = a1.props.cancelPurchaseActivated,
                                text = a2.ButtonCancel,
                                inputIcon = a1.props.cancelControllerIcon,
                            },
                        },
                        {
                            buttonType = ButtonType.PrimarySystem,
                            props = {
                                delayInputSeconds = 3,
                                isLoading = a1.props.isLoading,
                                isDisabled = a1.props.isDisabled,
                                isDelayedInput = a1.props.isDelayedInput,
                                enableInputDelayed = a1.props.enableInputDelayed,
                                onActivated = a1.props.buyItemActivated,
                                text = a2.BuyRobuxButton,
                                inputIcon = a1.props.buyItemControllerIcon,
                            },
                        },
                    },
                },
                footerContent = function()
                    -- Line: 323
                    -- upvalues: a2 (upval), Roact (upval), FitFrameVertical (upval), a1 (upval), FitTextLabel (upval)
                    -- upvalues: Font (val), Theme (val), ImageSetLabel (upval), IconSize (upval), u82 (upval)
                    -- upvalues: u16 (val)
                    local v1 = string.split(a2.RemainingBalance, " {robux} ")
                    local v2 = v1[1]
                    local v3 = v1[2]
                    local createElement = Roact.createElement
                    local v4 = FitFrameVertical
                    local v5 = {
                        BackgroundTransparency = 1,
                        width = UDim.new(1, 0),
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        contentPadding = UDim.new(0, 1),
                    }
                    v5[Roact.Ref] = a1.footerRef
                    v5[Roact.Change.AbsoluteSize] = a1.changeFooterSize

                    return createElement(
                        v4,
                        v5,
                        {
                            RemainingBalanceBefore = Roact.createElement(
                                FitTextLabel,
                                {
                                    LayoutOrder = 1,
                                    BackgroundTransparency = 1,
                                    width = FitTextLabel.Width.FitToText,
                                    Font = Font.Footer.Font,
                                    Text = v2,
                                    TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                                    TextColor3 = Theme.TextDefault.Color,
                                }
                            ),
                            RobuxIcon = Roact.createElement(
                                ImageSetLabel,
                                {
                                    LayoutOrder = 2,
                                    BackgroundTransparency = 1,
                                    Position = UDim2.new(0, 5, 0, 5),
                                    Size = UDim2.new(0, IconSize.Small, 0, IconSize.Small),
                                    ScaleType = Enum.ScaleType.Stretch,
                                    Image = u82,
                                    ImageColor3 = Theme.IconEmphasis.Color,
                                    ImageTransparency = Theme.IconEmphasis.Transparency,
                                }
                            ),
                            RemainingRobux = Roact.createElement(
                                FitTextLabel,
                                {
                                    LayoutOrder = 3,
                                    BackgroundTransparency = 1,
                                    width = FitTextLabel.Width.FitToText,
                                    Font = Font.Footer.Font,
                                    Text = u16,
                                    TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                                    TextColor3 = Theme.TextDefault.Color,
                                }
                            ),
                            RemainingBalanceAfter = Roact.createElement(
                                FitTextLabel,
                                {
                                    LayoutOrder = 4,
                                    BackgroundTransparency = 1,
                                    width = FitTextLabel.Width.FitToText,
                                    Font = Font.Footer.Font,
                                    Text = v3,
                                    TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                                    TextColor3 = Theme.TextDefault.Color,
                                }
                            ),
                        }
                    )
                end,
            }
        )
    end)
end

function v1:renderNewAlert()
    -- Line: 395
    -- upvalues: withLocalization (val), withStyle (val), Roact (val), InteractiveAlert (val), FitFrameVertical (val)
    -- upvalues: ProductDetails (val), FitTextLabel (val), ButtonType (val)
    return withLocalization({
        InsufficientFundsTitle = "IAPExperience.RobuxUpsell.Title.InsufficientFunds",
        DisclosurePayment = "IAPExperience.RobuxUpsell.Text.DisclosurePayment",
        RemainingBalance = "IAPExperience.RobuxUpsell.Text.RemainingBalance",
        BuyRobuxButton = "IAPExperience.RobuxUpsell.Action.BuyRobux",
        ButtonCancel = "IAPExperience.RobuxUpsell.Action.Cancel",
        LoadingText = "IAPExperience.RobuxUpsell.Text.Loading",
        NeedMoreRobux = "IAPExperience.RobuxUpsell.Text.NeedMoreRobux",
        BonusBannerV1 = "IAPExperience.RobuxUpsell.Text.BonusBannerV1",
        BonusBannerInfo = "IAPExperience.RobuxUpsell.Text.BonusBannerInfo",
        BuyRobuxQuestion = if not self.props.isLuobu then
            "IAPExperience.RobuxUpsell.Text.BuyRobuxQuestion"
        else
            "IAPExperience.RobuxUpsell.Text.BuyRobuxQuestionWithWarning",
        DisclosureTerms = if not self.props.isVng then
            "IAPExperience.RobuxUpsell.Text.DisclosureTerms"
        else
            "IAPExperience.RobuxUpsell.Text.VNGDisclosureTerms",
    })(function(a1)
        -- Line: 413
        -- upvalues: withStyle (upval), self (val), Roact (upval), InteractiveAlert (upval), FitFrameVertical (upval)
        -- upvalues: ProductDetails (upval), FitTextLabel (upval), ButtonType (upval)
        -- types: a1: table
        return withStyle(function(a1_2)
            -- Line: 414
            -- upvalues: a1 (val), self (upval), Roact (upval), InteractiveAlert (upval), FitFrameVertical (upval)
            -- upvalues: ProductDetails (upval), FitTextLabel (upval), ButtonType (upval)
            local Theme = a1_2.Theme
            local Font = a1_2.Font
            local u47 = a1.BuyRobuxQuestion
                .. " " .. (utf8.char(57346)) .. tostring(self.props.robuxPurchaseAmount)
            local u69 = ""

            if self.props.robuxPurchaseAmountBeforeBonus ~= nil then
                local v1 = ((utf8.char(57346))
                    .. "<s>" .. (tostring(self.props.robuxPurchaseAmountBeforeBonus)) .. "</s>")
                    .. " " .. (utf8.char(57346)) .. tostring(self.props.robuxPurchaseAmount)
                u47 = a1.BuyRobuxQuestion .. " " .. v1
                local v2 = self.props.robuxPurchaseAmount
                    - self.props.robuxPurchaseAmountBeforeBonus
                local v3 = (utf8.char(57346)) .. tostring(v2)
                u69 = a1.BonusBannerV1:gsub("{robux}", v3)
            end

            return (Roact.createElement(
                InteractiveAlert,
                {
                    screenSize = self.props.screenSize,
                    position = self.props.position,
                    anchorPoint = self.props.anchorPoint,
                    title = a1.NeedMoreRobux,
                    middleContent = function()
                        -- Line: 444
                        -- upvalues: Roact (upval), FitFrameVertical (upval), self (upval), ProductDetails (upval)
                        -- upvalues: Theme (val), FitTextLabel (upval), Font (val), u47 (ref), a1 (upval)
                        local createElement = Roact.createElement
                        local v1 = FitFrameVertical
                        local v2 = {
                            BackgroundTransparency = 1,
                            width = UDim.new(1, 0),
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            contentPadding = UDim.new(0, 15),
                        }
                        v2[Roact.Ref] = self.contentRef
                        v2[Roact.Change.AbsoluteSize] = self.changeContentSize

                        return createElement(
                            v1,
                            v2,
                            {
                                ItemDetails = Roact.createElement(
                                    ProductDetails,
                                    {
                                        layoutOrder = 1,
                                        model = self.props.model,
                                        itemIcon = self.props.itemIcon,
                                        itemName = self.props.itemName,
                                        itemRobuxCost = self.props.itemRobuxCost,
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
                                ConfirmationFrame = Roact.createElement(
                                    FitFrameVertical,
                                    {
                                        LayoutOrder = 3,
                                        BackgroundTransparency = 1,
                                        width = UDim.new(1, 0),
                                        FillDirection = Enum.FillDirection.Horizontal,
                                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                        VerticalAlignment = Enum.VerticalAlignment.Center,
                                        contentPadding = UDim.new(0, 1),
                                    },
                                    {
                                        WouldYouLikeText = Roact.createElement(
                                            FitTextLabel,
                                            {
                                                LayoutOrder = 1,
                                                BackgroundTransparency = 1,
                                                TextWrapped = true,
                                                RichText = true,
                                                width = FitTextLabel.Width.FitToText,
                                                maximumWidth = self.state.contentSize.X * 0.8,
                                                Font = Font.Body.Font,
                                                Text = u47,
                                                TextSize = Font.BaseSize * Font.Body.RelativeSize,
                                                TextColor3 = Theme.TextDefault.Color,
                                            }
                                        ),
                                    }
                                ),
                                DisclosureFrame = Roact.createElement(
                                    FitFrameVertical,
                                    {
                                        LayoutOrder = 4,
                                        BackgroundTransparency = 1,
                                        width = UDim.new(1, 0),
                                        FillDirection = Enum.FillDirection.Vertical,
                                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                        VerticalAlignment = Enum.VerticalAlignment.Center,
                                        contentPadding = UDim.new(0, 1),
                                    },
                                    {
                                        DisclosurePayment = Roact.createElement(
                                            FitTextLabel,
                                            {
                                                LayoutOrder = 1,
                                                BackgroundTransparency = 1,
                                                TextWrapped = true,
                                                width = FitTextLabel.Width.FitToText,
                                                Font = Font.Footer.Font,
                                                Text = a1.DisclosurePayment,
                                                TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                                                TextColor3 = Theme.TextDefault.Color,
                                            }
                                        ),
                                        DisclosureTerms = Roact.createElement(
                                            FitTextLabel,
                                            {
                                                LayoutOrder = 2,
                                                BackgroundTransparency = 1,
                                                width = FitTextLabel.Width.FitToText,
                                                Font = Font.Footer.Font,
                                                Text = a1.DisclosureTerms,
                                                TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                                                TextColor3 = Theme.TextDefault.Color,
                                            }
                                        ),
                                    }
                                ),
                            }
                        )
                    end,
                    buttonStackInfo = {
                        buttons = {
                            {
                                props = {
                                    isDisabled = self.props.isDisabled,
                                    onActivated = self.props.cancelPurchaseActivated,
                                    text = a1.ButtonCancel,
                                    inputIcon = self.props.cancelControllerIcon,
                                },
                            },
                            {
                                buttonType = ButtonType.PrimarySystem,
                                props = {
                                    delayInputSeconds = 3,
                                    isLoading = self.props.isLoading,
                                    isDisabled = self.props.isDisabled,
                                    isDelayedInput = self.props.isDelayedInput,
                                    enableInputDelayed = self.props.enableInputDelayed,
                                    onActivated = self.props.buyItemActivated,
                                    text = a1.BuyRobuxButton,
                                    inputIcon = self.props.buyItemControllerIcon,
                                },
                            },
                        },
                    },
                    footerContent = function() -- Line: 554; upvalues: self (upval), a1_2 (val), u69 (ref), a1 (upval)
                        return self:renderFooterExperiment(a1_2, u69, a1.BonusBannerInfo)
                    end,
                }
            ))
        end)
    end)
end

function v1:renderFooterExperiment(a2, a3, a4)
    -- Line: 562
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
                    AutomaticSize = Enum.AutomaticSize.Y,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(8, 0, 24, 16),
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
                                    TextWrap = true,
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