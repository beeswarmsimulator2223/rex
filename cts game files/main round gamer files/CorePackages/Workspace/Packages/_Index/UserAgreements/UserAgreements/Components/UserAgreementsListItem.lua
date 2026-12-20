-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserAgreements.UserAgreements.Components.UserAgreementsListItem
-- Decompile time: 31.51 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local dependencies = require(Parent_2.dependencies)
local TextService = game:GetService("TextService")
local Roact = dependencies.Roact
local RoactRodux = dependencies.RoactRodux
local UIBlox = dependencies.UIBlox
local Foundation = dependencies.Foundation
local Text = Foundation.Text
local Icon = Foundation.Icon
local Enums = Foundation.Enums
local t = dependencies.t
local RobloxAppEnums = dependencies.RobloxAppEnums
local AppPage = RobloxAppEnums.AppPage
local RoactServices = dependencies.RoactServices.RoactServices
local AppLinking = dependencies.RoactServiceTags.AppLinking
local NavigateDown = dependencies.NavigationRodux.Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = dependencies.SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local NotificationType = RobloxAppEnums.NotificationType
local withStyle = UIBlox.Core.Style.withStyle
local ArgCheck = dependencies.ArgCheck
local DEPRECATED_ImageSetLabel = require(script.Parent.DEPRECATED_ImageSetLabel)
local withLocalization = dependencies.Localization.withLocalization
local FFlagEnableModularizedUserAgreementsList = dependencies.SharedFlags.FFlagEnableModularizedUserAgreementsList
local GetFFlagVngTOSRevisedEnabled = dependencies.SharedFlags.GetFFlagVngTOSRevisedEnabled
local FFlagKISAUserAgreementsRedesign = dependencies.SharedFlags.FFlagKISAUserAgreementsRedesign
local u62 = game:DefineFastFlag("TrimLongTitleForTOSEnabled", false)
local RoactAppPolicy = dependencies.UniversalAppPolicy.RoactAppPolicy
local FitFrame = dependencies.FitFrame
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local v1 = game:DefineFastFlag("FixLocalizationOfStudioTermsForVNGSKU", false)
local v2 = game:DefineFastFlag("FixLocalizationOfMissingAgreementTitles", false)
local u96 = if not v1 then
    {
        TermsOfService = "CommonUI.UserAgreements.Popup.Agreement.TermsOfService",
        PrivacyPolicy = "CommonUI.UserAgreements.Popup.Agreement.PrivacyPolicy",
    }
else
    {
        TermsOfService = "CommonUI.UserAgreements.Popup.Agreement.TermsOfService",
        PrivacyPolicy = "CommonUI.UserAgreements.Popup.Agreement.PrivacyPolicy",
        StudioTermsForVNGSKU = "CommonUI.UserAgreements.Popup.Agreement.StudioTermsForVNGSKU",
    }

if v2 then
    u96.PersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.PersonalInformationPolicy"
    u96.ThirdPartyPersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.ThirdPartyPersonalInformationPolicy"
    u96.TransferPersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.TransferPersonalInformationPolicy"
    u96.OptionalPersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.OptionalPersonalInformationPolicy"
end

local v3 = Roact.PureComponent:extend("UserAgreementsListItem")

local function createImageElement(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 90
    -- upvalues: Roact (val), Icon (val), Enums (val), FFlagKISAUserAgreementsRedesign (val)
    -- upvalues: FFlagEnableModularizedUserAgreementsList (val)
    -- types: a4: number
    local v1

    if a7 then
        return Roact.createElement(
            Icon,
            {
                name = Enums.IconName.ChevronLargeRight,
                size = Enums.IconSize.Medium,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -a4, 0.5, 0),
            }
        )
    end

    if not FFlagKISAUserAgreementsRedesign then
        local createElement_3 = Roact.createElement
        v1 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 0.5),
            Size = UDim2.new(0, 14 * a2, 0, 14 * a2),
            Position = UDim2.new(1, -a4, 0.5, 0),
            Image = a3,
        }
        local Color = if not FFlagEnableModularizedUserAgreementsList then
            a5.SecondaryDefault.Color
        else
            a5.UIEmphasis.Color
        v1.ImageColor3 = Color
        v1.ImageTransparency = if not FFlagEnableModularizedUserAgreementsList then
            a5.SecondaryDefault.Transparency
        else
            0

        return createElement_3(a1, v1)
    end

    local createElement_2 = Roact.createElement
    v1 = {}
    local ArrowUpRightFromSquare = if not a6 then
        Enums.IconName.ArrowLargeRight
    else
        Enums.IconName.ArrowUpRightFromSquare
    v1.name = ArrowUpRightFromSquare
    local Small = if not a6 then Enums.IconSize.Medium else Enums.IconSize.Small
    v1.size = Small
    v1.AnchorPoint = Vector2.new(1, 0.5)
    v1.Position = UDim2.new(1, if not a6 then -a4 else -math.floor(a4 * 0.75), 0.5, 0)

    return createElement_2(Icon, v1)
end

v3.validateProps = t.strictInterface({
    LayoutOrder = t.integer,
    Size = if GetFFlagVngTOSRevisedEnabled() then nil else t.UDim2,
    agreement = t.strictInterface({
        id = t.string,
        agreementType = t.string,
        clientType = t.string,
        displayUrl = t.string,
        regulationType = t.string,
        agreementBodyText = t.optional(t.string),
    }),
    minHeight = t.optional(t.integer),
    widthOffset = t.optional(t.integer),
    agreementTitleKey = t.optional(t.string),
    margin = t.optional(
        t.strictInterface({
            top = t.integer,
            right = t.integer,
            bottom = t.integer,
            left = t.integer,
        })
    ),
    navigateDown = t.callback,
    agreementTypeExists = t.optional(t.boolean),
    useExternalBrowserForDisclaimerLinks = t.optional(t.boolean),
    linking = t.optional(t.table),
    hideLink = t.optional(t.boolean),
    checkBoxPresent = t.optional(t.boolean),
    useMutedText = t.optional(t.boolean),
    useExternalLinkArrow = t.optional(t.boolean),
    useChevronArrow = t.optional(t.boolean),
    useBoldTitle = t.optional(t.boolean),
})
v3.defaultProps = {agreementTypeExists = false, margin = FitFrame.Rect.square(0)}

function openExternalBrowser(a1, a2) -- Line: 180; upvalues: ArgCheck (val)
    ArgCheck.isNotNil(a1, "linking")
    ArgCheck.isType(a2, "string", "url")
    a1:openURL(a2)
end

function v3.init(a1) -- Line: 187; upvalues: Roact (val), FFlagEnableModularizedUserAgreementsList (val)
    local v1, v2 = Roact.createBinding(false)
    a1.buttonPressed = v1
    a1.updateButtonPressed = v2

    function a1.onButtonInputBegan(a1_2, a2) -- Line: 190; upvalues: a1 (val)
        if a2.UserInputType ~= Enum.UserInputType.Touch
            and a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
            return
        end

        if a1.buttonPressed:getValue() then
            return
        end

        a1.updateButtonPressed(true)
    end

    function a1.onButtonInputEnded() -- Line: 202; upvalues: a1 (val)
        if a1.buttonPressed:getValue() then
            a1.updateButtonPressed(false)
        end
    end

    function a1.showLinkText() -- Line: 208; upvalues: FFlagEnableModularizedUserAgreementsList (upval), a1 (val)
        if FFlagEnableModularizedUserAgreementsList then
            return not a1.props.hideLink and not a1.props.agreementTypeExists
        end

        return not a1.props.agreementTypeExists
    end
end

function v3:renderWithProviders(a2, a3)
    -- Line: 217
    -- upvalues: FFlagEnableModularizedUserAgreementsList (val), GetFFlagVngTOSRevisedEnabled (val), TextService (val)
    -- upvalues: ImageSetLabel (val), Images (val), DEPRECATED_ImageSetLabel (val), Roact (val), u62 (val)
    -- upvalues: AppPage (val), NotificationType (val), Text (val), FFlagKISAUserAgreementsRedesign (val)
    -- upvalues: StyledTextLabel (val), createImageElement (val)
    local v1, v2, v3, v4, v5
    local LayoutOrder = self.props.LayoutOrder
    local Size = self.props.Size
    local v6 = self.props.minHeight or 55
    local v7 = self.props.widthOffset or 0
    local margin = self.props.margin
    local agreement = self.props.agreement
    local v8 = self.props.checkBoxPresent or false
    local v9 = self.props.useMutedText or false
    local v10 = self.props.useExternalLinkArrow or false
    local v11 = self.props.useChevronArrow or false
    local v12 = self.props.useBoldTitle or false
    local Font = a3.Font
    local Theme = a3.Theme
    local Tokens = a3.Tokens
    local v13 = -(margin.left + margin.right + 14)
    local FontSize_350 = if not FFlagEnableModularizedUserAgreementsList then
        Font.BaseSize * Font.Header2.RelativeSize
    else
        if not v8 then
            Font.BaseSize * Font.Header2.RelativeSize
        else
            Tokens.FontSize.FontSize_350
    local v14 = 20 / FontSize_350
    local v15 = Font.BaseSize * Font.CaptionHeader.RelativeSize
    local v16 = 14 / v15
    local displayUrl = agreement.displayUrl
    local agreementTitle = a2.agreementTitle
    local shortTitle = a2.shortTitle
    local v17 = v6

    if GetFFlagVngTOSRevisedEnabled()
        and self.state.titleTextWidth
        and 100 < self.state.titleTextWidth then
        v17 = math.max(v6, TextService:GetTextSize(agreementTitle, FontSize_350, Font.Body.Font, (Vector2.new(self.state.titleTextWidth, (1 / 0)))).Y + 20 + margin.top + margin.bottom)
    end

    if not FFlagEnableModularizedUserAgreementsList then
        v1 = DEPRECATED_ImageSetLabel
        v2 = 1
        v3 = "LuaApp/icons/navigation/pushRight_small"
    else
        v1 = ImageSetLabel
        v2 = 3
        v3 = Images["icons/navigation/pushRight"]
    end

    local createElement = Roact.createElement
    local v18 = {LayoutOrder = LayoutOrder}
    v18.Size = if not GetFFlagVngTOSRevisedEnabled() then Size else UDim2.new(1, v7, 0, v17)
    v18.AutoButtonColor = false
    v18.BackgroundColor3 = a3.Theme.BackgroundOnPress.Color
    v18.BackgroundTransparency = self.buttonPressed:map(function(a1) -- Line: 282; upvalues: a3 (val)
        return a1 and a3.Theme.BackgroundOnPress.Transparency or 1
    end)
    v18.BorderSizePixel = 0
    v18[Roact.Event.InputBegan] = self.onButtonInputBegan
    v18[Roact.Event.InputEnded] = self.onButtonInputEnded

    v18[Roact.Event.Activated] = function()
        -- Line: 288
        -- upvalues: self (val), displayUrl (val), agreementTitle (val), u62 (upval), shortTitle (val), AppPage (upval)
        -- upvalues: NotificationType (upval)
        if self.props.useExternalBrowserForDisclaimerLinks then
            openExternalBrowser(self.props.linking, displayUrl)
            return
        end

        local v1 = agreementTitle

        if u62 and 30 < (string.len(agreementTitle)) then
            v1 = if shortTitle == nil then "Terms" else if shortTitle ~= "" then shortTitle else "Terms"
        end

        self.props.navigateDown({
            name = AppPage.GenericWebPage,
            detail = displayUrl,
            extraProps = {title = v1, notificationType = NotificationType.OPEN_CUSTOM_WEBVIEW},
        })
    end

    local v19 = {}
    local createElement_2 = Roact.createElement
    local v20 = {
        PaddingTop = UDim.new(0, margin.top),
        PaddingBottom = UDim.new(0, margin.bottom),
        PaddingLeft = UDim.new(0, margin.left),
    }

    if not FFlagEnableModularizedUserAgreementsList or not v8 then
        v4 = UDim.new(0, 0)
    else
        v4 = UDim.new(0, if not v10 then margin.right * 2 else math.floor(margin.right * 2 * 0.75))
    end

    v20.PaddingRight = v4
    v19.Padding = createElement_2("UIPadding", v20)
    local createElement_3 = Roact.createElement
    v20 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, v13, 1, 0)}
    v4 = {}
    local createElement_4 = Roact.createElement
    local v21 = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v4.ListLayout = createElement_4("UIListLayout", v21)

    if v12 then
        v5 = Roact.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                BackgroundTransparency = 1,
                Size = UDim2.new(if not v8 then 1 else 0.9, 0, 0, 0),
                Text = agreementTitle,
            }
        )
    elseif FFlagKISAUserAgreementsRedesign then
        v5 = Roact.createElement(
            Text,
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                tag = {
                    ["auto-y text-body-medium text-wrap text-align-x-left content-muted"] = v9,
                    ["text-body-medium text-wrap text-align-x-left content-emphasis"] = not v9,
                },
                Size = UDim2.new(if not v8 then 1 else 0.9, 0, 0, 0),
                AutomaticSize = if not v9 then Enum.AutomaticSize.Y else nil,
                Text = agreementTitle,
            }
        )
    elseif not GetFFlagVngTOSRevisedEnabled() then
        local createElement_8 = Roact.createElement
        v21 = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(if not FFlagEnableModularizedUserAgreementsList then 1 else if not v8 then 1 else 0.9, 0, 0, if not FFlagEnableModularizedUserAgreementsList then 20 else 40),
            Position = UDim2.new(0, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            Text = agreementTitle,
        }
        local Font_3 = if not FFlagEnableModularizedUserAgreementsList then
            Font.Header2.Font
        else
            Font.Body.Font
        v21.Font = Font_3
        v21.TextSize = FontSize_350
        v21.LineHeight = v14
        v21.TextColor3 = Theme.TextMuted.Color
        v21.TextTransparency = Theme.TextMuted.Transparency
        v21.TextXAlignment = Enum.TextXAlignment.Left
        v21.TextWrapped = not not FFlagEnableModularizedUserAgreementsList
        v21.TextYAlignment = Enum.TextYAlignment.Center
        v5 = createElement_8("TextLabel", v21)
    else
        v5 = Roact.createElement(
            StyledTextLabel,
            {
                layoutOrder = 1,
                size = UDim2.new(1, 0, 0, 0),
                text = agreementTitle,
                fontStyle = Font.Body,
                colorStyle = Theme.TextMuted,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Center,
                textTruncate = Enum.TextTruncate.None,
                automaticSize = Enum.AutomaticSize.Y,
                onAbsoluteSizeChange = function(a1) -- Line: 363; upvalues: self (val)
                    local AbsoluteSize = a1.AbsoluteSize

                    if self.state.titleTextWidth ~= AbsoluteSize.X then
                        self:setState({titleTextWidth = AbsoluteSize.X})
                    end
                end,
            }
        )
    end

    v4.TitleText = v5
    v5 = self.showLinkText()
        and Roact.createElement(
            "TextLabel",
            {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextTransparency = 0.5,
                Size = UDim2.new(1, 0, 0, 14),
                Text = displayUrl,
                Font = Font.Header2.Font,
                TextSize = v15,
                LineHeight = v16,
                TextColor3 = Theme.TextEmphasis.Color,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
        )
        or nil
    v4.LinkText = v5
    v19.TextLayout = createElement_3("Frame", v20, v4)
    v19.RightImage = createImageElement(v1, v2, v3, margin.right, Theme, v10, v11)

    return createElement("ImageButton", v18, v19)
end

function v3.render(a1) -- Line: 423; upvalues: u96 (ref), withLocalization (val), withStyle (val)
    return withLocalization({
        shortTitle = "CommonUI.UserAgreements.Popup.TitleOnWebview",
        agreementTitle = a1.props.agreementTitleKey or u96[a1.props.agreement.agreementType]
            or "CommonUI.UserAgreements.Popup.DefaultAgreementTitle",
    })(function(a1_2) -- Line: 433; upvalues: withStyle (upval), a1 (val)
        return withStyle(function(a1_3) -- Line: 434; upvalues: a1 (upval), a1_2 (val)
            return a1:renderWithProviders(a1_2, a1_3)
        end)
    end)
end

v3 = RoactAppPolicy.connect(function(a1) -- Line: 440
    return {useExternalBrowserForDisclaimerLinks = a1.shouldUseExternalBrowserForDisclaimerLinks()}
end)(v3)
v3 = RoactServices.connect({linking = AppLinking})(v3)

return (RoactRodux.connect(
    nil,
    function(a1) -- Line: 450; upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
        return {
            navigateDown = function(a1_2)
                -- Line: 452
                -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), a1 (val)
                -- upvalues: NavigateDown (upval)
                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(a1_2))
                    return
                end

                a1(NavigateDown(a1_2))
            end,
        }
    end
)(v3))