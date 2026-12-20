-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.DisclaimerLinks
-- Decompile time: 22.07 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Roact = require(Parent.Roact)

require(Parent.React)

local RoactRodux = require(Parent.RoactRodux)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local LinkButton = UIBlox.App.Button.LinkButton
local ContextualMenu = UIBlox.App.Menu.ContextualMenu
local MenuDirection = UIBlox.App.Menu.MenuDirection
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local RoactServices = require(Parent.RoactServices).RoactServices
local RoactAppPolicy = require(Parent.UniversalAppPolicy).RoactAppPolicy
local Cryo = require(Parent.Cryo)
local Style = require(Parent.Style)
local GetTextSize = Style.GetTextSize
local useDesignTokens = Style.useDesignTokens
local UiMode = require(Parent.RobloxAppEnums).UiMode
local useUiModeInfo = require(Parent.RobloxAppHooks).useUiModeInfo
local FFlagFoundationStylingOnSignUp = require(Parent.SharedFlags).FFlagFoundationStylingOnSignUp
local DisclaimerLinksVariant = require(AuthCommon.Enums.DisclaimerLinksVariant)
local FitChildren = require(AuthCommon.Components.FitChildren)
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local TransitionAnimation = require(AuthCommon.Enums.TransitionAnimation)
local withLocalization = require(Parent.Localization).withLocalization
local withStyle = UIBlox.Style.withStyle
local OpenExternalBrowser = require(AuthCommon.Thunks.OpenExternalBrowser)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AuthAnalytics = require(Parent.AuthAnalytics)
local authFormInteraction = AuthAnalytics.Events.authFormInteraction
local EventStreamConstants = AuthAnalytics.EventStreamConstants
local DisclaimerLinkButtons = require(script.Parent.DisclaimerLinkButtons)
local RegisterAuditContent = require(AuthCommon.Components.RegisterAuditContent)
local RegisterAdditionalAuditContent = require(AuthCommon.Components.RegisterAdditionalAuditContent)
local GetFFlagEnableAuditForSinglePageSignUp = (require(Parent.SharedFlags)).GetFFlagEnableAuditForSinglePageSignUp
local u141 = {[DisclaimerLinksVariant.Default] = "TextDefault", [DisclaimerLinksVariant.Link] = nil}
local u147 = {affordance = Foundation.Enums.StateLayerAffordance.None}

local function createFoundationLink(a1, a2, a3, a4, a5, a6)
    -- Line: 71
    -- upvalues: Roact (val), Foundation (val), u147 (val)
    -- types: a1: string, a2: function, a3: number, a4: boolean?, a5: string?, a6: string?
    if a4 then
        return Roact.createElement(
            Foundation.View,
            {
                tag = "auto-xy padding-small",
                onActivated = a2,
                stateLayer = u147,
                LayoutOrder = a3,
                testId = a6,
            },
            {
                Label = Roact.createElement(
                    Foundation.Text,
                    {
                        RichText = true,
                        Text = ("<u>%*</u>"):format(a1),
                        tag = ("auto-xy content-emphasis %*"):format(a5 or "text-caption-small"),
                    }
                ),
            }
        )
    end

    return Roact.createElement(
        Foundation.Button,
        {
            text = a1,
            variant = Foundation.Enums.ButtonVariant.Utility,
            size = Foundation.Enums.ButtonSize.Small,
            onActivated = a2,
            LayoutOrder = a3,
            testId = a6,
        }
    )
end

local v1 = Roact.PureComponent:extend("DisclaimerLinks")

function v1.init(a1)
    -- Line: 131
    -- upvalues: OpenExternalBrowser (val), AppPage (val), TransitionAnimation (val), UrlBuilder (val)
    -- upvalues: authFormInteraction (val), EventStreamConstants (val)
    function a1.openDisclaimerLink(a1_2)
        -- Line: 132
        -- upvalues: a1 (val), OpenExternalBrowser (upval), AppPage (upval), TransitionAnimation (upval)
        -- types: a1_2: string
        local props = a1.props

        if props.useExternalBrowserForDisclaimerLinks then
            OpenExternalBrowser(props.linking, a1_2)
            return
        end

        props.navigateDown({
            name = AppPage.GenericWebPage,
            detail = a1_2,
            extraProps = {title = "", transitionAnimation = TransitionAnimation.SlideInFromRight},
        })
    end

    function a1.openTermsLink()
        -- Line: 148
        -- upvalues: UrlBuilder (upval), a1 (val), authFormInteraction (upval), EventStreamConstants (upval)
        local v1 = UrlBuilder.static.about.terms()
        local props = a1.props

        if props.ctx then
            authFormInteraction(props.ctx, EventStreamConstants.Field.TermsOfService, props.state)
        end

        a1.openDisclaimerLink(v1)
    end

    function a1.openPrivacyLink()
        -- Line: 157
        -- upvalues: UrlBuilder (upval), a1 (val), authFormInteraction (upval), EventStreamConstants (upval)
        local v1 = UrlBuilder.static.about.privacy()
        local props = a1.props

        if props.ctx then
            authFormInteraction(props.ctx, EventStreamConstants.Field.PrivacyPolicy, props.state)
        end

        a1.openDisclaimerLink(v1)
    end
end

function v1.render(a1)
    -- Line: 167
    -- upvalues: withLocalization (val), withStyle (val), UiMode (val), FFlagFoundationStylingOnSignUp (val), u141 (val)
    -- upvalues: GetTextSize (val), FitChildren (val), Roact (val), ImageSetLabel (val)
    -- upvalues: GetFFlagEnableAuditForSinglePageSignUp (val), RegisterAuditContent (val)
    -- upvalues: RegisterAdditionalAuditContent (val), UrlBuilder (val), ContextualMenu (val), MenuDirection (val)
    -- upvalues: LinkButton (val), normalizeFontFace (val), DisclaimerLinksVariant (val), Cryo (val)
    -- upvalues: createFoundationLink (val), FFlagLuaAppAddTestIdsForArrow (val), DisclaimerLinkButtons (val)
    local props = a1.props
    local isDualLayout = props.isDualLayout
    local LoginView = props.tokens.LuaApps.LoginView
    local boxPadding = if not LoginView then 4 else LoginView.boxPadding

    return withLocalization({
        termsOfUseText = "CommonUI.Features.Label.Terms",
        termsOfUseTextLong = "CommonUI.Features.Label.TermsOfUse",
        privacyPolicyText = "CommonUI.Features.Label.Privacy",
        privacyPolicyTextLong = "CommonUI.Features.Label.PrivacyPolicy",
    })(function(a1_2)
        -- Line: 179
        -- upvalues: withStyle (upval), props (val), UiMode (upval), FFlagFoundationStylingOnSignUp (upval)
        -- upvalues: u141 (upval), isDualLayout (val), GetTextSize (upval), boxPadding (val), FitChildren (upval)
        -- upvalues: Roact (upval), ImageSetLabel (upval), LoginView (val)
        -- upvalues: GetFFlagEnableAuditForSinglePageSignUp (upval), RegisterAuditContent (upval)
        -- upvalues: RegisterAdditionalAuditContent (upval), UrlBuilder (upval), ContextualMenu (upval), a1 (val)
        -- upvalues: MenuDirection (upval), LinkButton (upval), normalizeFontFace (upval)
        -- upvalues: DisclaimerLinksVariant (upval), Cryo (upval), createFoundationLink (upval)
        -- upvalues: FFlagLuaAppAddTestIdsForArrow (upval), DisclaimerLinkButtons (upval)
        -- types: a1_2: table
        return withStyle(function(a1_3)
            -- Line: 180
            -- upvalues: props (upval), UiMode (upval), FFlagFoundationStylingOnSignUp (upval), u141 (upval)
            -- upvalues: isDualLayout (upval), a1_2 (val), GetTextSize (upval), boxPadding (upval), FitChildren (upval)
            -- upvalues: Roact (upval), ImageSetLabel (upval), LoginView (upval)
            -- upvalues: GetFFlagEnableAuditForSinglePageSignUp (upval), RegisterAuditContent (upval)
            -- upvalues: RegisterAdditionalAuditContent (upval), UrlBuilder (upval), ContextualMenu (upval), a1 (upval)
            -- upvalues: MenuDirection (upval), LinkButton (upval), normalizeFontFace (upval)
            -- upvalues: DisclaimerLinksVariant (upval), Cryo (upval), createFoundationLink (upval)
            -- upvalues: FFlagLuaAppAddTestIdsForArrow (upval), DisclaimerLinkButtons (upval)
            local v1 = props.uiModeInfo.uiMode == UiMode.TenFoot
            local LayoutOrder = props.LayoutOrder
            local u15 = if not FFlagFoundationStylingOnSignUp then nil else u141[props.variant]
            local BaseSize = a1_3.Font.BaseSize
            local u22 = if not isDualLayout then
                "CommonUI.Features.Label.Terms"
            else
                "CommonUI.Features.Label.TermsOfUse"
            local u25 = if not isDualLayout then
                "CommonUI.Features.Label.Privacy"
            else
                "CommonUI.Features.Label.PrivacyPolicy"
            local termsOfUseTextLong = if not isDualLayout then
                a1_2.termsOfUseText
            else
                a1_2.termsOfUseTextLong
            local privacyPolicyTextLong = if not isDualLayout then
                "<b>" .. a1_2.privacyPolicyText .. "</b>"
            else
                a1_2.privacyPolicyTextLong
            local u60 = GetTextSize(" ", BaseSize, a1_3.Tokens.Typography.TitleLarge.Font, Vector2.new(10000, 10000)).X
                / 2
            local X = GetTextSize("-", BaseSize, a1_3.Tokens.Typography.TitleLarge.Font, Vector2.new(10000, 10000)).X
            local Y = GetTextSize(a1_2.privacyPolicyText, BaseSize, a1_3.Tokens.Typography.TitleLarge.Font, Vector2.new(10000, 10000)).Y
            local v2 = Y + boxPadding

            if isDualLayout then
                v2 = 2 * (Y + 2 * boxPadding)
            end

            local FitFrame = if not isDualLayout then FitChildren.FitFrame else "Frame"

            local function u101()
                -- Line: 224
                -- upvalues: Roact (upval), ImageSetLabel (upval), LoginView (upval), a1_3 (val)
                return {
                    Image = Roact.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            ImageTransparency = 0,
                            Size = UDim2.new(0, LoginView.disclaimerIconSize, 0, LoginView.disclaimerIconSize),
                            Position = UDim2.fromOffset(0, 0),
                            ScaleType = Enum.ScaleType.Fit,
                            Image = LoginView.linkIcon,
                            ImageColor3 = a1_3.Theme.UIEmphasis.Color,
                        }
                    ),
                }
            end

            local function v3()
                -- Line: 239
                -- upvalues: props (upval), GetFFlagEnableAuditForSinglePageSignUp (upval), RegisterAuditContent (upval)
                -- upvalues: termsOfUseTextLong (val), Roact (upval), u22 (val), privacyPolicyTextLong (val), u25 (val)
                -- upvalues: isDualLayout (upval), a1_2 (upval), RegisterAdditionalAuditContent (upval)
                -- upvalues: UrlBuilder (upval)
                if props.enableAuditContentCapture and GetFFlagEnableAuditForSinglePageSignUp() then
                    local v1 = {
                        TermsAuditContent = RegisterAuditContent
                            and termsOfUseTextLong
                                and Roact.createElement(
                                    RegisterAuditContent,
                                    {
                                        translationKey = u22,
                                        translatedSourceString = termsOfUseTextLong,
                                    }
                                ),
                    }
                    local v2 = RegisterAuditContent

                    if v2 then
                        v2 = privacyPolicyTextLong

                        if v2 then
                            local createElement_2 = Roact.createElement
                            local v3 = {translationKey = u25}
                            local privacyPolicyTextLong_2 = if not isDualLayout then
                                a1_2.privacyPolicyText
                            else
                                a1_2.privacyPolicyTextLong
                            v3.translatedSourceString = privacyPolicyTextLong_2
                            v2 = createElement_2(RegisterAuditContent, v3)
                        end
                    end

                    v1.PrivacyAuditContent = v2
                    v1.TermsLinkAuditContent = RegisterAdditionalAuditContent
                        and Roact.createElement(
                            RegisterAdditionalAuditContent,
                            {
                                contentKey = "termsLink",
                                value = UrlBuilder.static.about.terms(),
                            }
                        )
                    v1.PrivacyLinkAuditContent = RegisterAdditionalAuditContent
                        and Roact.createElement(
                            RegisterAdditionalAuditContent,
                            {
                                contentKey = "privacyLink",
                                value = UrlBuilder.static.about.privacy(),
                            }
                        )

                    return v1
                end

                return {}
            end

            local function v4()
                -- Line: 272
                -- upvalues: Roact (upval), u60 (val), isDualLayout (upval), ContextualMenu (upval)
                -- upvalues: termsOfUseTextLong (val), a1_3 (val), a1 (upval), LoginView (upval), u101 (val)
                -- upvalues: privacyPolicyTextLong (val), MenuDirection (upval), LinkButton (upval), u15 (val), X (val)
                -- upvalues: normalizeFontFace (upval), BaseSize (val)
                local v1, v2
                local v3 = {}
                local createElement = Roact.createElement
                local v4 = {
                    Padding = UDim.new(0, u60),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = if not isDualLayout then
                        Enum.FillDirection.Horizontal
                    else
                        Enum.FillDirection.Vertical,
                    HorizontalAlignment = if not isDualLayout then
                        Enum.HorizontalAlignment.Center
                    else
                        Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
                v3.UIListLayout = createElement("UIListLayout", v4)

                if not isDualLayout then
                    v1 = nil
                else
                    v1 = Roact.createElement(
                        ContextualMenu,
                        {
                            open = true,
                            stayOnActivated = true,
                            isElementBackgroundVisible = false,
                            isElementDividerVisible = false,
                            closeBackgroundVisible = false,
                            topElementRounded = false,
                            bottomElementRounded = false,
                            buttonProps = {
                                {
                                    text = termsOfUseTextLong,
                                    fontStyle = a1_3.Font.Header1,
                                    onActivated = a1.openTermsLink,
                                    rightSideGadgetSize = Vector2.new(LoginView.disclaimerIconSize + LoginView.disclaimerPadding, LoginView.disclaimerIconSize),
                                    renderRightSideGadget = u101,
                                },
                                {
                                    text = privacyPolicyTextLong,
                                    fontStyle = a1_3.Font.Header1,
                                    onActivated = a1.openPrivacyLink,
                                    rightSideGadgetSize = Vector2.new(LoginView.disclaimerIconSize + LoginView.disclaimerPadding, LoginView.disclaimerIconSize),
                                    renderRightSideGadget = u101,
                                },
                            },
                            horizontalAlignment = Enum.HorizontalAlignment.Center,
                            menuDirection = MenuDirection.Down,
                            contextMenuWidthOverride = UDim.new(1, 0),
                            elementHeight = LoginView.disclaimerElementHeight,
                            openPositionX = UDim.new(0, 0),
                            openPositionY = UDim.new(0, 0),
                            screenSize = Vector2.new(0, 0),
                        }
                    )
                end

                v3.ContextualMenu = v1

                if isDualLayout then
                    v1 = nil
                else
                    local createElement_3 = Roact.createElement
                    v4 = {
                        fontStyle = "Header2",
                        layoutOrder = 1,
                        underlineAlwaysEnabled = true,
                        text = termsOfUseTextLong,
                    }
                    v2 = if not isDualLayout then
                        UDim2.new(0, 0, 1, 0)
                    else
                        UDim2.new(1, 0, 0.5, 0)
                    v4.size = v2
                    v4.onActivated = a1.openTermsLink
                    v4.colorStyleDefault = u15
                    v4.colorStyleHover = u15
                    v1 = createElement_3(LinkButton, v4)
                end

                v3.TermsOfUse = v1
                v3.Hyphen = if isDualLayout then
                    nil
                else
                    Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            Text = " ",
                            LayoutOrder = 2,
                            Size = UDim2.new(0, X, 1, 0),
                            FontFace = normalizeFontFace(a1_3.Tokens.Typography.TitleLarge.Font),
                            TextColor3 = a1_3.Theme.TextEmphasis.Color,
                            TextTransparency = a1_3.Theme.TextEmphasis.Transparency,
                            TextSize = BaseSize,
                        }
                    )

                if isDualLayout then
                    v1 = nil
                else
                    local createElement_5 = Roact.createElement
                    v4 = {
                        fontStyle = "Header2",
                        layoutOrder = 3,
                        underlineAlwaysEnabled = true,
                        text = privacyPolicyTextLong,
                    }
                    v2 = if not isDualLayout then
                        UDim2.new(0, 0, 1, 0)
                    else
                        UDim2.new(1, 0, 0.5, 0)
                    v4.size = v2
                    v4.onActivated = a1.openPrivacyLink
                    v4.colorStyleDefault = u15
                    v4.colorStyleHover = u15
                    v1 = createElement_5(LinkButton, v4)
                end

                v3.PrivacyPolicy = v1

                return v3
            end

            if props.variant == DisclaimerLinksVariant.Foundation
                and not isDualLayout
                and not v1 then
                local createElement = Roact.createElement
                local v5 = {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    LayoutOrder = LayoutOrder,
                }
                local join = Cryo.Dictionary.join
                local v6 = {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
                local v7 = if not FFlagLuaAppAddTestIdsForArrow then nil else "--auth-disclaimer-link-terms"
                v6.TermsOfUse = createFoundationLink(a1_2.termsOfUseText, a1.openTermsLink, 1, props.underlineLinks, props.underlinedLinkTextTag, v7)
                v7 = if not FFlagLuaAppAddTestIdsForArrow then nil else "--auth-disclaimer-link-privacy"
                v6.PrivacyPolicy = createFoundationLink(a1_2.privacyPolicyText, a1.openPrivacyLink, 2, props.underlineLinks, props.underlinedLinkTextTag, v7)

                return createElement("Frame", v5, join(v6, (v3())))
            end

            if v1 then
                if GetFFlagEnableAuditForSinglePageSignUp() then
                    return Roact.createFragment(
                        Cryo.Dictionary.join(
                            {
                                DisclaimerLinkButtons = Roact.createElement(
                                    DisclaimerLinkButtons,
                                    {
                                        textTos = termsOfUseTextLong,
                                        activatedTos = a1.openTermsLink,
                                        textPrivacy = privacyPolicyTextLong,
                                        activatedPrivacy = a1.openPrivacyLink,
                                        fillDirection = props.fillDirection,
                                        layoutOrder = LayoutOrder,
                                        tokens = LoginView,
                                    }
                                ),
                            },
                            (v3())
                        )
                    )
                end

                return Roact.createElement(
                    DisclaimerLinkButtons,
                    {
                        textTos = termsOfUseTextLong,
                        activatedTos = a1.openTermsLink,
                        textPrivacy = privacyPolicyTextLong,
                        activatedPrivacy = a1.openPrivacyLink,
                        fillDirection = props.fillDirection,
                        layoutOrder = LayoutOrder,
                        tokens = LoginView,
                    }
                )
            end

            local v8 = {
                BackgroundTransparency = 1,
                fitAxis = if isDualLayout then nil else FitChildren.FitAxis.Width,
                Size = UDim2.new(1, 0, 0, v2),
                LayoutOrder = LayoutOrder,
            }

            if GetFFlagEnableAuditForSinglePageSignUp() then
                return Roact.createElement(FitFrame, v8, Cryo.Dictionary.join(v4(), (v3())))
            end

            return Roact.createElement(FitFrame, v8, (v4()))
        end)
    end)
end

v1 = RoactRodux.connect(
    function(a1, a2) -- Line: 446
        return {}
    end,
    function(a1) -- Line: 448; upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
        return {
            navigateDown = function(a1_2)
                -- Line: 450
                -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), a1 (val)
                -- upvalues: NavigateDown (upval)
                if FFlagSignalsNavP3Dispatch then
                    return NavigationCommands.down(NavigationCommands.fromLegacyPage(a1_2))
                end

                return a1(NavigateDown(a1_2))
            end,
        }
    end
)(v1)
v1 = RoactAppPolicy.connect(function(a1) -- Line: 460
    return {useExternalBrowserForDisclaimerLinks = a1.shouldUseExternalBrowserForDisclaimerLinks()}
end)(v1)
local u198 = RoactServices.connect({linking = AppLinking})(v1)

return function(a1)
    -- Line: 471
    -- upvalues: useDesignTokens (val), useUiModeInfo (val), Roact (val), u198 (val), Cryo (val)
    return Roact.createElement(
        u198,
        Cryo.Dictionary.join(
            {tokens = useDesignTokens(), uiModeInfo = useUiModeInfo()},
            a1
        )
    )
end