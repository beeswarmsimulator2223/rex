-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.BuyRobux.BuyRobuxPage
-- Decompile time: 22.81 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local LocalizationService = game:GetService("LocalizationService")
local GuiService = game:GetService("GuiService")
local Roact = require(Parent_2.Roact)
local RoactGamepad = require(Parent_2.RoactGamepad)
local Cryo = require(Parent_2.Cryo)
local UIBlox = require(Parent_2.UIBlox)
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local Images = UIBlox.App.ImageSet.Images
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local withStyle = UIBlox.Core.Style.withStyle
local useStyleMetadata = UIBlox.Core.Style.useStyleMetadata
local Foundation = require(Parent_2.Foundation)
local ColorMode = Foundation.Enums.ColorMode
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local RoactFitComponents = require(Parent_2.RoactFitComponents)
local FitFrameHorizontal = RoactFitComponents.FitFrameHorizontal
local FitTextLabel = RoactFitComponents.FitTextLabel
local FullscreenFrame = require(Parent_2.AppBlox).FullscreenFrame
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local formatNumber = require(Parent.Utility.formatNumber)
local Animator = require(Parent.Generic.Animator)
local getEnableCompensatingScrollingFrame = require(Parent.Flags.getEnableCompensatingScrollingFrame)
local getUserInputEventData = require(Parent.Utility.getUserInputEventData)
local RobuxPackage = require(Parent_3.RobuxPackage)
local FFlagBuyRobuxPageFitToViewport = require(Parent.Flags.FFlagBuyRobuxPageFitToViewport)
local u95 = Roact.Component:extend(script.Name)
local u96 = Images["icons/common/goldrobux"]
local u97 = Images["icons/logo/block"]
local u98 = {
    Images["icons/graphic/robuxcoin1_xxlarge"],
    Images["icons/graphic/robuxcoin2_xxlarge"],
    Images["icons/graphic/robuxcoin3_xxlarge"],
    Images["icons/graphic/robuxcoin4_xxlarge"],
    Images["icons/graphic/robuxcoin5_xxlarge"],
    Images["icons/graphic/robuxcoin6_xxlarge"],
}
local u105 = Images["icons/navigation/close"]

function u95.init(a1)
    -- Line: 85
    -- upvalues: RoactGamepad (val), Roact (val), FFlagBuyRobuxPageFitToViewport (val), GuiService (val)
    a1.state = {showMessageBanner = false}
    a1.buttonRefs = RoactGamepad.createRefCache()
    a1.scrollingFrameRef = Roact.createRef()

    if FFlagBuyRobuxPageFitToViewport then
        a1.packageLayoutRef = Roact.createRef()
        local v1, v2 = Roact.createBinding(UDim2.new())
        a1.canvasSize = v1
        a1.setCanvasSize = v2

        function a1.updateCanvasSize() -- Line: 96; upvalues: a1 (val)
            local current = a1.scrollingFrameRef.current
            local current_2 = a1.packageLayoutRef.current

            if current and current_2 and 0 < current.AbsoluteSize.X then
                a1.setCanvasSize(UDim2.fromScale(current_2.AbsoluteContentSize.X / current.AbsoluteSize.X, 0))
            end
        end
    end

    function a1.getGamepadNextSelectionLeft(a1_2) -- Line: 106; upvalues: a1 (val)
        return a1_2 > 1 and a1.buttonRefs[a1_2 - 1] or nil
    end

    function a1.getGamepadNextSelectionRight(a1_2) -- Line: 110; upvalues: a1 (val)
        return a1_2 < #a1.buttonRefs and a1.buttonRefs[a1_2 + 1] or nil
    end

    function a1.initSelectionChangedListener() -- Line: 114; upvalues: a1 (val), GuiService (upval)
        if a1.selectionListener ~= nil then
            a1.selectionListener:Disconnect()

            a1.selectionListener = nil
        end

        if a1.selectionListener ~= nil then
            a1.selectionListener:Disconnect()

            a1.selectionListener = nil
        end

        a1.selectionListener = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
            -- Line: 125
            -- upvalues: a1 (upval), GuiService (upval)
            if a1.state.selectedPackage == nil
                or GuiService.SelectedCoreObject == nil
                or a1.state.selectedPackage ~= GuiService.SelectedCoreObject then
                a1:setState({selectedPackage = GuiService.SelectedCoreObject})
            end
        end)
    end
end

function u95.didMount(a1) -- Line: 137; upvalues: FFlagBuyRobuxPageFitToViewport (val)
    a1.initSelectionChangedListener()

    if FFlagBuyRobuxPageFitToViewport and a1.props.isConsoleSize then
        a1.updateCanvasSize()
    end
end

function u95.didUpdate(a1, a2, a3) -- Line: 144; types: a1: table, a2: table, a3: table
    local props = a1.props

    if a2.hasNativePurchaseSucceeded ~= props.hasNativePurchaseSucceeded
        and props.hasNativePurchaseSucceeded then
        a1:setState({showMessageBanner = true})

        task.delay(
            3,
            function() -- Line: 150; upvalues: a1 (val)
                a1:setState({showMessageBanner = false})
            end
        )
    end
end

function u95.willUnmount(a1) -- Line: 157
    if a1.selectionListener ~= nil then
        a1.selectionListener:Disconnect()

        a1.selectionListener = nil
    end
end

function u95:getScale() -- Line: 165
    if self.props.isConsoleSize then
        return 1
    end

    return 0.65
end

function u95.render(a1)
    -- Line: 175
    -- upvalues: Roact (val), MultiTextLocalizer (val), withSelectionCursorProvider (val)
    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                BannerText = {key = "IAPExperience.BuyRobux.Banner.Text"},
                BannerTitle = {key = "IAPExperience.BuyRobux.Banner.Title"},
                SuccessfulMessage = {key = "IAPExperience.BuyRobux.Alert.SuccessfulMessage"},
            },
            render = function(a1_2) -- Line: 188; upvalues: withSelectionCursorProvider (upval), a1 (val); types: a1_2: table
                return withSelectionCursorProvider(function(a1_3) -- Line: 189; upvalues: a1 (upval), a1_2 (val)
                    return a1:renderWithLocale(a1_2, a1_3)
                end)
            end,
        }
    )
end

function u95:movePackageToAttentionArea(a2)
    -- Line: 197
    -- upvalues: getEnableCompensatingScrollingFrame (val), FFlagBuyRobuxPageFitToViewport (val)
    -- types: self: table, a2: userdata
    if not getEnableCompensatingScrollingFrame() then
        return
    end

    local current = self.scrollingFrameRef.current

    if current ~= nil and a2 ~= nil then
        local v1
        local X = current.AbsoluteSize.X
        local v2 = 48 * self:getScale()

        if FFlagBuyRobuxPageFitToViewport and self.props.isConsoleSize then
            v1 = a2.AbsolutePosition.X - current.AbsolutePosition.X - v2
            local v3 = v1 + a2.AbsoluteSize.X + 2 * v2
            local X_2 = current.CanvasPosition.X

            if v1 < 0 then
                current.CanvasPosition = Vector2.new(X_2 + v1, 0)
                self:reportScrollingFrameCompensationHappened()

                return
            end

            if X < v3 then
                current.CanvasPosition = Vector2.new(X_2 + v3 - X, 0)
                self:reportScrollingFrameCompensationHappened()
            end

            return
        end

        v1 = a2.AbsolutePosition.X - v2

        if v1 < 0 then
            current.CanvasPosition = Vector2.new(v1, 0)
            self:reportScrollingFrameCompensationHappened()

            return
        end

        if not (X < a2.AbsolutePosition.X + a2.AbsoluteSize.X + v2) then
            return
        end

        current.CanvasPosition = Vector2.new(v1, 0)
        self:reportScrollingFrameCompensationHappened()
    end
end

function u95:reportScrollingFrameCompensationHappened() -- Line: 242; upvalues: getUserInputEventData (val)
    local props = self.props

    if not props.onAnalyticEvent then
        return
    end

    props.onAnalyticEvent("UserPurchaseFlow", (getUserInputEventData(props.analyticId, "", "BuyRobux", "ScrollingFrame", "Compensated")))
end

function u95:renderWithLocale(a2, a3)
    -- Line: 253
    -- upvalues: FFlagBuyRobuxPageFitToViewport (val), withStyle (val), Roact (val), RobuxPackage (val), u98 (val)
    -- upvalues: ColorMode (val), ImageSetButton (val), u105 (val), CursorKind (val), Animator (val)
    -- upvalues: ImageSetLabel (val), u97 (val), FitTextLabel (val), FitFrameHorizontal (val), u96 (val)
    -- upvalues: formatNumber (val), LocalizationService (val), normalizeFontFace (val), FullscreenFrame (val)
    -- types: self: table, a2: table
    local props = self.props
    local isConsoleSize = FFlagBuyRobuxPageFitToViewport

    if isConsoleSize then
        isConsoleSize = props.isConsoleSize
    end

    return withStyle(function(a1)
        -- Line: 257
        -- upvalues: props (val), self (val), isConsoleSize (val), Roact (upval), RobuxPackage (upval), u98 (upval)
        -- upvalues: ColorMode (upval), ImageSetButton (upval), u105 (upval), a3 (val), CursorKind (upval)
        -- upvalues: Animator (upval), ImageSetLabel (upval), u97 (upval), FitTextLabel (upval), a2 (val)
        -- upvalues: FitFrameHorizontal (upval), u96 (upval), formatNumber (upval), LocalizationService (upval)
        -- upvalues: normalizeFontFace (upval), FullscreenFrame (upval)
        local createElement_4, packageId, v1, v2, v3
        local Theme = a1.Theme
        local Font = a1.Font
        local v4 = props.robuxPackages ~= nil
        local v5 = if props.robuxPackages == nil then 6 else #props.robuxPackages
        local u444 = 32 * self:getScale()
        local v6 = {
            LeadingPadding = not isConsoleSize
                and Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        LayoutOrder = 0,
                        Size = UDim2.new(0, 80 * self:getScale(), 0, 1),
                    }
                ),
        }
        local createElement_2 = Roact.createElement
        local v7 = {}
        local Ref = Roact.Ref
        v7[Ref] = if not isConsoleSize then nil else self.packageLayoutRef
        local AbsoluteContentSize = Roact.Change.AbsoluteContentSize
        v7[AbsoluteContentSize] = if not isConsoleSize then nil else self.updateCanvasSize
        v7.HorizontalAlignment = Enum.HorizontalAlignment.Left
        v7.VerticalAlignment = if not isConsoleSize then
            Enum.VerticalAlignment.Center
        else
            Enum.VerticalAlignment.Top
        v7.FillDirection = Enum.FillDirection.Horizontal
        v7.SortOrder = Enum.SortOrder.LayoutOrder
        v7.Padding = UDim.new(0, 16 * self:getScale())
        v6.RobuxPackageChildren = createElement_2("UIListLayout", v7)
        v6.TrailingPadding = not isConsoleSize
            and Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    LayoutOrder = v5 + 1,
                    Size = UDim2.new(0, 80 * self:getScale(), 0, 1),
                }
            )

        for i = 1, v5 do
            v1 = i + 1
            createElement_4 = Roact.createElement
            v2 = {
                layoutOrder = i,
                scale = self:getScale(),
                fitToViewport = if not isConsoleSize then nil else true,
            }
            v3 = false

            if self.state.selectedPackage ~= nil then
                v3 = self.state.selectedPackage == self.buttonRefs[i]:getValue()
            end

            v2.selected = v3
            packageId = if not v4 then tostring(i) else props.robuxPackages[i].packageId
            v2.packageId = packageId
            v2.robuxAmount = if not v4 then nil else props.robuxPackages[i].robuxAmount
            v2.currencyAmountStr = if not v4 then nil else props.robuxPackages[i].currencyAmountStr
            v2.robuxMoreAmount = if not v4 then nil else props.robuxPackages[i].robuxMoreAmount
            v2.robuxImage = u98[i]
            v2.forwardRef = self.buttonRefs[i]
            v2.nextSelectionLeft = self.getGamepadNextSelectionLeft(i)
            v2.nextSelectionRight = self.getGamepadNextSelectionRight(i)

            function v2.onActivated(a1) -- Line: 310; upvalues: props (upval); types: a1: string?
                props.robuxPackageActivated(a1)
            end

            function v2.onSelect(a1) -- Line: 313; upvalues: self (upval)
                self:movePackageToAttentionArea((a1:getValue()))
            end

            function v2.onHover(a1, a2) -- Line: 316; upvalues: self (upval); types: a2: boolean
                if not a2 then
                    self:setState({selectedPackage = ""})
                    return
                end

                if self.state.selectedPackage == a1:getValue() then
                    return
                end

                self:setState({selectedPackage = a1:getValue()})
            end

            v6[v1] = (createElement_4(RobuxPackage, v2))
        end

        local v8 = {
            BuyRobuxPageBackground = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    ZIndex = 0,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                    Visible = self.props.showBackground,
                },
                {
                    BackgroundImage = Roact.createElement(
                        "ImageLabel",
                        {
                            BackgroundTransparency = 1,
                            ImageTransparency = 0,
                            Image = if props.themeName ~= ColorMode.Dark then
                                "rbxasset://textures/AvatarEditorImages/AvatarEditor_LightTheme.png"
                            else
                                "rbxasset://textures/AvatarEditorImages/AvatarEditor.png",
                            Size = UDim2.new(1, 0, 1, 0),
                        }
                    ),
                    Backdrop = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = if props.themeName ~= ColorMode.Dark then 0.7 else 0.5,
                            BackgroundColor3 = Color3.new(0, 0, 0),
                            Size = UDim2.new(1, 0, 1, 0),
                        }
                    ),
                }
            ),
        }
        local createElement_8 = Roact.createElement
        v1 = {}
        local v9 = if not isConsoleSize then
            UDim2.new(0, 48 * self:getScale(), 0, 48 * self:getScale())
        else
            UDim2.new(0, 48, 1, -36)
        v1.Position = v9
        v1.AnchorPoint = Vector2.new(0, 0)
        v1.Size = UDim2.new(0, 36, 0, 36)
        v1.Image = u105
        v1.BackgroundColor3 = Color3.new(0, 0, 0)
        v1.BackgroundTransparency = 0.7
        v1.BorderSizePixel = 0
        v1.SelectionImageObject = a3(CursorKind.RoundedRect)
        v1.Visible = self.props.showCloseButton
        v1[Roact.Event.Activated] = props.onPageClose
        v9 = {
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 16 * self:getScale())}
            ),
        }
        v8.CloseButton = createElement_8(ImageSetButton, v1, v9)
        v8.MessageBannerAnimator = Roact.createElement(
            Animator,
            {
                animateDown = true,
                ZIndex = 10,
                shouldAnimate = props.shouldAnimate,
                shouldShow = self.state.showMessageBanner,
                renderChildren = function()
                    -- Line: 376
                    -- upvalues: Roact (upval), props (upval), ColorMode (upval), self (upval), u444 (val)
                    -- upvalues: ImageSetLabel (upval), u97 (upval), Theme (val), FitTextLabel (upval), a2 (upval)
                    -- upvalues: Font (val)
                    local createElement = Roact.createElement
                    local v1 = {BackgroundTransparency = 0, AnchorPoint = Vector2.new(0, 0)}
                    local v2 = if props.themeName ~= ColorMode.Dark then
                        Color3.fromRGB(198, 203, 206)
                    else
                        Color3.fromRGB(17, 18, 20)
                    v1.BackgroundColor3 = v2
                    v1.Position = UDim2.fromOffset(48 * self:getScale(), 40 * self:getScale())
                    v1.Size = UDim2.new(1, -96 * self:getScale(), 0, u444 * 2)

                    return createElement(
                        "Frame",
                        v1,
                        {
                            UICorner = Roact.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(0, 16 * self:getScale())}
                            ),
                            Icon = Roact.createElement(
                                ImageSetLabel,
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 1,
                                    ImageTransparency = 0,
                                    AnchorPoint = Vector2.new(0, 0.5),
                                    Image = u97,
                                    ImageColor3 = Theme.TextEmphasis.Color,
                                    Position = UDim2.fromOffset(24 * self:getScale(), u444),
                                    Size = UDim2.fromOffset(36 * self:getScale(), 36 * self:getScale()),
                                }
                            ),
                            AlertMessage = Roact.createElement(
                                FitTextLabel,
                                {
                                    LayoutOrder = 2,
                                    BackgroundTransparency = 1,
                                    AnchorPoint = Vector2.new(0, 0.5),
                                    Position = UDim2.fromOffset(80 * self:getScale(), u444),
                                    width = FitTextLabel.Width.FitToText,
                                    Text = a2.SuccessfulMessage,
                                    Font = Font.Header1.Font,
                                    TextColor3 = Theme.TextEmphasis.Color,
                                    TextTransparency = Theme.TextEmphasis.Transparency,
                                    TextSize = u444,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                            ),
                        }
                    )
                end,
            }
        )
        local createElement_11 = Roact.createElement
        v1 = {BackgroundTransparency = 1}
        v9 = if not isConsoleSize then
            UDim2.new(1, -96 * self:getScale(), 0, 48 * self:getScale())
        else
            UDim2.new(0.95, 0, 1, -u444)
        v1.Position = v9
        v1.AnchorPoint = Vector2.new(1, 0)
        v1.height = UDim.new(0, u444)
        v1.contentPadding = UDim.new(0, 4)
        v1.FillDirection = Enum.FillDirection.Horizontal
        v1.VerticalAlignment = Enum.VerticalAlignment.Center
        v9 = {
            Icon = Roact.createElement(
                ImageSetLabel,
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    ImageTransparency = 0,
                    Size = UDim2.fromOffset(u444 + 15 * self:getScale(), u444 + 15 * self:getScale()),
                    Image = u96,
                }
            ),
        }
        local createElement_13 = Roact.createElement
        v3 = {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            width = FitTextLabel.Width.FitToText,
            Text = if not props.robuxBalance then
                ""
            else
                formatNumber(LocalizationService.RobloxLocaleId, props.robuxBalance),
            Font = Font.Header1.Font,
        }
        local Color = if not props.showBackground then
            Theme.TextEmphasis.Color
        else
            Color3.fromRGB(255, 255, 255)
        v3.TextColor3 = Color
        v3.TextTransparency = Theme.TextEmphasis.Transparency
        v3.TextSize = u444
        v9.BalanceText = createElement_13(FitTextLabel, v3)
        v8.RobuxBalanceFrame = createElement_11(FitFrameHorizontal, v1, v9)
        local createElement_14 = Roact.createElement
        v1 = {
            BackgroundTransparency = 1,
            Position = if not isConsoleSize then
                UDim2.fromOffset(96 * self:getScale(), 146 * self:getScale())
            else
                nil,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = if not isConsoleSize then nil else 1,
        }
        v9 = {
            UIPadding = isConsoleSize
                and Roact.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0.05, 0),
                        PaddingRight = UDim.new(0.05, 0),
                    }
                ),
            (Roact.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 36 * self:getScale()),
                }
            )),
        }
        local createElement_17 = Roact.createElement
        local v10 = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = normalizeFontFace(v11.Tokens.Typography.HeadingLarge.Font),
            Text = a2.BannerTitle,
            TextSize = 46 * self:getScale(),
        }
        local Color_2 = if not props.showBackground then
            Theme.TextEmphasis.Color
        else
            Color3.fromRGB(255, 255, 255)
        v10.TextColor3 = Color_2
        v9.BannerTitle = createElement_17("TextLabel", v10)
        local createElement_18 = Roact.createElement
        v10 = {
            BackgroundTransparency = 1,
            LayoutOrder = if not isConsoleSize then 1 else 2,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = if not isConsoleSize then nil else true,
            FontFace = normalizeFontFace(v11.Tokens.Typography.HeadingSmall.Font),
            Text = a2.BannerText,
            TextSize = 38 * self:getScale(),
        }
        local Color_3 = if not props.showBackground then
            Theme.TextEmphasis.Color
        else
            Color3.fromRGB(255, 255, 255)
        v10.TextColor3 = Color_3
        v9.BannerText = createElement_18("TextLabel", v10)
        v8.BannerFrame = createElement_14("Frame", v1, v9)
        local createElement_19 = Roact.createElement
        v1 = {
            Position = if not isConsoleSize then UDim2.new(0, 0, 0, 310 * self:getScale()) else nil,
        }
        v9 = if not isConsoleSize then
            UDim2.new(1, 0, 0, 615 * self:getScale())
        else
            UDim2.fromScale(1, 0.85)
        v1.Size = v9
        v1.LayoutOrder = if not isConsoleSize then nil else 1
        v1.AutomaticSize = Enum.AutomaticSize.None
        local canvasSize = if not isConsoleSize then UDim2.new(0, 0, 0, 0) else self.canvasSize
        v1.CanvasSize = canvasSize
        v1.AutomaticCanvasSize = if not isConsoleSize then
            Enum.AutomaticSize.X
        else
            Enum.AutomaticSize.None
        v1.ScrollingEnabled = v4
        v1.ScrollingDirection = Enum.ScrollingDirection.X
        v1.ScrollBarImageTransparency = 1
        v1.ScrollBarThickness = 0
        v1.Selectable = false
        v1.BackgroundTransparency = 1
        v1[Roact.Ref] = self.scrollingFrameRef
        local AbsoluteSize = Roact.Change.AbsoluteSize
        v1[AbsoluteSize] = if not isConsoleSize then nil else self.updateCanvasSize
        v8.RobuxPackageTilesFrame = createElement_19("ScrollingFrame", v1, v6)

        if isConsoleSize then
            v8.Content = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                {
                    BottomPadding = Roact.createElement(
                        "UIPadding",
                        {PaddingBottom = UDim.new(0.07, 0)}
                    ),
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 10),
                        }
                    ),
                    TopBar = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 0,
                            Size = UDim2.fromScale(1, 0.1),
                        },
                        {
                            CloseButton = v8.CloseButton,
                            RobuxBalanceFrame = v8.RobuxBalanceFrame,
                        }
                    ),
                    BannerFrame = v8.BannerFrame,
                    RobuxList = Roact.createElement(
                        "Frame",
                        {
                            LayoutOrder = 3,
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(1, 0),
                        },
                        {
                            UIFlexItem = Roact.createElement(
                                "UIFlexItem",
                                {FlexMode = Enum.UIFlexMode.Fill}
                            ),
                            UIListLayout = Roact.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Vertical,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                }
                            ),
                            UIPadding = Roact.createElement(
                                "UIPadding",
                                {
                                    PaddingLeft = UDim.new(0.05, 0),
                                    PaddingRight = UDim.new(0.05, 0),
                                }
                            ),
                            TopPadding = Roact.createElement(
                                "Frame",
                                {
                                    LayoutOrder = 0,
                                    BackgroundTransparency = 1,
                                    Size = UDim2.fromScale(0, 0.1),
                                }
                            ),
                            RobuxPackageTilesFrame = v8.RobuxPackageTilesFrame,
                        }
                    ),
                }
            )
            v8.CloseButton = nil
            v8.RobuxBalanceFrame = nil
            v8.BannerFrame = nil
            v8.RobuxPackageTilesFrame = nil
        end

        return Roact.createElement(
            FullscreenFrame,
            {BackgroundTransparency = 0, BackgroundColor3 = Theme.BackgroundDefault.Color},
            v8
        )
    end)
end

return function(a1) -- Line: 595; upvalues: useStyleMetadata (val), Roact (val), u95 (val), Cryo (val)
    return Roact.createElement(
        u95,
        Cryo.Dictionary.join(
            a1,
            {themeName = (useStyleMetadata()).ThemeName}
        )
    )
end