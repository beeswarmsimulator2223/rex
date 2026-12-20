-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.ProductPurchasePrompt
-- Decompile time: 12.43 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local RoactFitComponents = require(Parent_2.RoactFitComponents)
local FitFrameVertical = RoactFitComponents.FitFrameVertical
local FitTextLabel = RoactFitComponents.FitTextLabel
local UIBlox = require(Parent_2.UIBlox)
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local withStyle = UIBlox.Core.Style.withStyle
local useDefaultFocusBehavior = require(Parent_2.ReactFocusNavigation).useDefaultFocusBehavior
local Cryo = require(Parent_2.Cryo)
local ModelViewport = require(script.Parent.Parent.Generic.ModelViewport)
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local shouldShowNewUpsellModalExperiment = require(Parent.Utility.Experiments.shouldShowNewUpsellModalExperiment)
local DesktopUpsellExperiment = require(Parent.Utility.Experiments.DesktopUpsellExperiment)
local ProductPurchaseModal = require(script.Parent.v2.ProductPurchaseModal)
local u74 = Images["icons/common/robux"]
local u77 = utf8.char(57346)
local default = require(Parent_2.LoggingProtocol).default
local PurchaseModalV1ShownCounter = require(Parent.Generic.Events.PurchaseModalCounter).PurchaseModalV1ShownCounter
local logger = require(Parent.Utility.logger)
local getAppContext = require(Parent.Utility.getAppContext)
local FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt = require(Parent.Flags.FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt)
local v1 = Roact.Component:extend(script.Name)
v1.validateProps = t.strictInterface({
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    screenSize = t.Vector2,
    isLoading = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    isDelayedInput = t.optional(t.boolean),
    enableInputDelayed = t.optional(t.boolean),
    itemIcon = t.union(t.string, t.table),
    model = t.optional(t.table),
    itemName = t.string,
    itemRobuxCost = t.number,
    currentBalance = t.number,
    currentBalanceValid = t.optional(t.boolean),
    isGamePass = t.optional(t.boolean),
    testPurchase = t.optional(t.boolean),
    buyItemControllerIcon = t.optional(t.table),
    cancelControllerIcon = t.optional(t.table),
    buyItemActivated = t.callback,
    cancelPurchaseActivated = t.callback,
    isLuobu = t.optional(t.boolean),
    defaultFocusRef = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then nil else t.callback,
    containerRef = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then nil else t.callback,
})
v1.defaultProps = {
    isLoading = false,
    isDisabled = false,
    testPurchase = false,
    isDelayedInput = false,
    enableInputDelayed = false,
    isLuobu = false,
    isGamePass = false,
    currentBalanceValid = true,
    anchorPoint = Vector2.new(0.5, 0.5),
    position = UDim2.new(0.5, 0, 0.5, 0),
}

function v1.init(a1) -- Line: 101; upvalues: Roact (val)
    a1.contentRef = Roact.createRef()
    a1.footerRef = Roact.createRef()
    a1.state = {contentSize = Vector2.new(0, 0), footerSize = Vector2.new(0, 0)}

    function a1.changeContentSize(a1_2) -- Line: 109; upvalues: a1 (val)
        if a1.state.contentSize ~= a1_2.AbsoluteSize then
            a1:setState({contentSize = a1_2.AbsoluteSize})
        end
    end

    function a1.changeFooterSize(a1_2) -- Line: 117; upvalues: a1 (val)
        if a1.state.footerSize ~= a1_2.AbsoluteSize then
            a1:setState({footerSize = a1_2.AbsoluteSize})
        end
    end
end

function v1.render(a1)
    -- Line: 126
    -- upvalues: shouldShowNewUpsellModalExperiment (val), DesktopUpsellExperiment (val), Roact (val)
    -- upvalues: ProductPurchaseModal (val), MultiTextLocalizer (val)
    local v1 = if not a1.props.isLuobu then
        "IAPExperience.PurchasePrompt.Text.BuyItemQuestion"
    else
        "IAPExperience.PurchasePrompt.Text.BuyItemQuestionIncludingWarning"
    local isGamePass = a1.props.isGamePass

    if not shouldShowNewUpsellModalExperiment() and not DesktopUpsellExperiment.shouldShowNewModal() then
        return Roact.createElement(
            MultiTextLocalizer,
            {
                keys = {
                    BuyItemTitle = {
                        key = if not isGamePass then
                            "IAPExperience.PurchasePrompt.Title.BuyItem"
                        else
                            "IAPExperience.PurchasePrompt.Title.BuyGamepass",
                    },
                    BuyItemQuestion = {key = v1, params = {name = a1.props.itemName}},
                    RemainingBalance = {key = "IAPExperience.PurchasePrompt.Text.RemainingBalance"},
                    TestPurchaseText = {key = "IAPExperience.PurchasePrompt.Text.TestPurchase"},
                    ButtonCancel = {key = "IAPExperience.PurchasePrompt.Action.Cancel"},
                    LoadingText = {key = "IAPExperience.PurchasePrompt.Text.Loading"},
                },
                render = function(a1_2) -- Line: 179; upvalues: a1 (val)
                    return a1:renderAlert(a1_2)
                end,
            }
        )
    end

    return Roact.createElement(
        ProductPurchaseModal,
        {
            product = {
                itemIcon = a1.props.itemIcon,
                itemName = a1.props.itemName,
                itemRobuxCost = a1.props.itemRobuxCost,
            },
            balanceAmount = a1.props.currentBalance,
            balanceAmountValid = a1.props.currentBalanceValid,
            buttons = {
                buyItemActivated = a1.props.buyItemActivated,
                buyItemControllerIcon = a1.props.buyItemControllerIcon,
                buyItemIsDelayedInput = a1.props.isDelayedInput,
                buyItemEnableInputDelayed = a1.props.enableInputDelayed,
                cancelActivated = a1.props.cancelPurchaseActivated,
                isDisabled = a1.props.isDisabled,
            },
            screenSize = a1.props.screenSize,
        }
    )
end

function v1:renderAlert(a2)
    -- Line: 185
    -- upvalues: logger (val), getAppContext (val), default (val), PurchaseModalV1ShownCounter (val), withStyle (val)
    -- upvalues: u77 (val), Roact (val), ModelViewport (val), ImageSetLabel (val), InteractiveAlert (val)
    -- upvalues: FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt (val), FitFrameVertical (val), FitTextLabel (val)
    -- upvalues: ButtonType (val), u74 (val), normalizeFontFace (val)
    local props = self.props
    logger.debug({
        message = "Purchase Modal V1 Shown",
        screenHeight = props.screenSize.Y,
        screenWidth = props.screenSize.X,
        portrait = props.screenSize.X < props.screenSize.Y,
        appContext = getAppContext(),
    })

    default:logRobloxTelemetryCounter(
        PurchaseModalV1ShownCounter,
        1,
        {
            screenHeight = props.screenSize.Y,
            screenWidth = props.screenSize.X,
            portrait = props.screenSize.X < props.screenSize.Y,
            appContext = getAppContext(),
        }
    )

    return withStyle(function(a1)
        -- Line: 202
        -- upvalues: self (val), a2 (val), u77 (upval), Roact (upval), ModelViewport (upval), ImageSetLabel (upval)
        -- upvalues: InteractiveAlert (upval), FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt (upval)
        -- upvalues: FitFrameVertical (upval), FitTextLabel (upval), ButtonType (upval), u74 (upval)
        -- upvalues: normalizeFontFace (upval)
        local Theme = a1.Theme
        local Font = a1.Font
        local Color = Theme.IconEmphasis.Color
        local v1 = string.format("rgb(%d,%d,%d)", math.round(Color.R * 255), math.round(Color.G * 255), (math.round(Color.B * 255)))
        local u29 = self.state.contentSize.X * 0.85
        local u43 = string.format("%s <font color=\"%s\">%s</font>%d", a2.RemainingBalance, v1, u77, self.props.currentBalance - self.props.itemRobuxCost)
        local u83 = if not self.props.model then
            Roact.createElement(
                ImageSetLabel,
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    ImageTransparency = 0,
                    Position = UDim2.new(0, 5, 0, 5),
                    Size = UDim2.new(0, 85, 0, 85),
                    ScaleType = Enum.ScaleType.Stretch,
                    Image = self.props.itemIcon,
                }
            )
        else
            Roact.createElement(
                ModelViewport,
                {
                    LayoutOrder = 1,
                    model = self.props.model,
                    Size = UDim2.fromOffset(85, 85),
                    Position = UDim2.fromOffset(5, 5),
                }
            )
        local createElement_3 = Roact.createElement
        local v2 = InteractiveAlert
        local v3 = {
            defaultChildRef = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then
                nil
            else
                self.props.containerRef,
            screenSize = self.props.screenSize,
            position = self.props.position,
            anchorPoint = self.props.anchorPoint,
            title = a2.BuyItemTitle,
            middleContent = function()
                -- Line: 246
                -- upvalues: Roact (upval), FitFrameVertical (upval), self (upval), u83 (val), FitTextLabel (upval)
                -- upvalues: Font (val), a2 (upval), Theme (val)
                local createElement = Roact.createElement
                local v1 = FitFrameVertical
                local v2 = {
                    BackgroundTransparency = 1,
                    width = UDim.new(1, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    contentPadding = UDim.new(0, 24),
                }
                v2[Roact.Ref] = self.contentRef
                v2[Roact.Change.AbsoluteSize] = self.changeContentSize

                return createElement(
                    v1,
                    v2,
                    {
                        ItemIcon = u83,
                        ItemName = Roact.createElement(
                            FitTextLabel,
                            {
                                LayoutOrder = 2,
                                BackgroundTransparency = 1,
                                TextWrapped = true,
                                width = FitTextLabel.Width.FitToText,
                                maximumWidth = self.state.contentSize.X,
                                Font = Font.Footer.Font,
                                Text = a2.BuyItemQuestion,
                                TextSize = Font.BaseSize * Font.Body.RelativeSize,
                                TextColor3 = Theme.TextDefault.Color,
                            }
                        ),
                    }
                )
            end,
        }
        local v4 = {
            disableGamepadRefs = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then nil else true,
        }
        local v5 = {}
        local v6 = {}
        local v7 = {}
        local isDisabled = self.props.isDisabled or self.props.isLoading
        v7.isDisabled = isDisabled
        v7.onActivated = self.props.cancelPurchaseActivated
        v7.text = a2.ButtonCancel
        v7.inputIcon = self.props.cancelControllerIcon
        v6.props = v7
        v7 = {
            buttonType = ButtonType.PrimarySystem,
            props = {
                delayInputSeconds = 3,
                isLoading = self.props.isLoading,
                isDisabled = self.props.isDisabled,
                isDelayedInput = self.props.isDelayedInput,
                enableInputDelayed = self.props.enableInputDelayed,
                onActivated = self.props.buyItemActivated,
                icon = u74,
                text = tostring(self.props.itemRobuxCost),
                inputIcon = self.props.buyItemControllerIcon,
                buttonRef = if not FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then
                    nil
                else
                    self.props.defaultFocusRef,
            },
        }
        v5[1] = v6
        v5[2] = v7
        v4.buttons = v5
        v3.buttonStackInfo = v4

        function v3.footerContent()
            -- Line: 304
            -- upvalues: self (upval), Roact (upval), FitFrameVertical (upval), u29 (val), normalizeFontFace (upval)
            -- upvalues: a1 (val), u43 (val), Font (val), Theme (val), FitTextLabel (upval), a2 (upval)
            local v1, v2

            if not self.props.currentBalanceValid then
                return Roact.None
            end

            if not self.props.testPurchase then
                local createElement = Roact.createElement
                v1 = FitFrameVertical
                v2 = {
                    BackgroundTransparency = 1,
                    width = UDim.new(1, 0),
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    contentPadding = UDim.new(0, 2),
                }
                v2[Roact.Ref] = self.footerRef
                v2[Roact.Change.AbsoluteSize] = self.changeFooterSize

                return createElement(
                    v1,
                    v2,
                    {
                        RemainingBalanceText = Roact.createElement(
                            "TextLabel",
                            {
                                LayoutOrder = 1,
                                BackgroundTransparency = 1,
                                RichText = true,
                                TextWrapped = true,
                                Position = UDim2.fromScale(0, 0.5),
                                Size = UDim2.fromOffset(u29, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                                FontFace = normalizeFontFace(a1.Tokens.Typography.CaptionSmall.Font),
                                Text = u43,
                                TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                                TextColor3 = Theme.TextDefault.Color,
                            }
                        ),
                    }
                )
            end

            local createElement_3 = Roact.createElement
            v1 = FitFrameVertical
            v2 = {
                BackgroundTransparency = 1,
                width = UDim.new(1, 0),
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                contentPadding = UDim.new(0, 2),
            }
            v2[Roact.Ref] = self.footerRef
            v2[Roact.Change.AbsoluteSize] = self.changeFooterSize

            return createElement_3(
                v1,
                v2,
                {
                    TestPurchaseTest = Roact.createElement(
                        FitTextLabel,
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            width = FitTextLabel.Width.FitToText,
                            Font = Font.Footer.Font,
                            Text = a2.TestPurchaseText,
                            TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                            TextColor3 = Theme.TextDefault.Color,
                        }
                    ),
                }
            )
        end

        return createElement_3(v2, v3)
    end)
end

if FFlagAddDefaultFocusNavSelectorsOnBuyPurchasePrompt then
    local u225 = v1

    function v1(a1) -- Line: 365; upvalues: useDefaultFocusBehavior (val), Roact (val), u225 (val), Cryo (val)
        local v1, v2 = useDefaultFocusBehavior()
        return Roact.createElement(
            u225,
            Cryo.Dictionary.join(
                a1,
                {defaultFocusRef = v1, containerRef = v2}
            )
        )
    end
end

return v1