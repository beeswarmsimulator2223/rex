-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.ProfileQRCodePage.ProfileQRCodePage
-- Decompile time: 19.03 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Localization = require(Parent.Localization)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local ProfileShareLinks = require(Parent.ProfileShareLinks)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useProfileShareLink = ProfileShareLinks.Hooks.useProfileShareLink
local ProfileSharePolicyEnum = ProfileShareLinks.Enums.ProfileSharePolicyEnum
local RoactUtils = require(Parent.RoactUtils)
local useCloseWithBackButton = require(Parent.AppBlox).useCloseWithBackButton
local Button = UIBlox.App.Button.Button
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local VerticalScrollView = UIBlox.App.Container.VerticalScrollView
local Images = UIBlox.App.ImageSet.Images
local Foundation = require(Parent.Foundation)
local InputLabel = Foundation.InputLabel
local InputLabelSize = Foundation.Enums.InputLabelSize
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local ProfileQRCodeTopElements = require(ProfileQRCode.Components.ProfileQRCodeTopElements)
local QRCodeView = require(ProfileQRCode.Components.QRCodeView)
local TextKeys = require(ProfileQRCode.Common.TextKeys)
local useIsWideMode = require(Parent.SocialCommon).Hooks.useIsWideMode
local useLocalization = Localization.Hooks.useLocalization
local useStyle = UIBlox.Core.Style.useStyle
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local u127 = Color3.new(1, 1, 1)
local FFlagProfileQRCodeFixFocusNavigation = require(ProfileQRCode.Flags.FFlagProfileQRCodeFixFocusNavigation)
local FFlagProfileQRCodeGamepadBackFix = require(ProfileQRCode.Flags.FFlagProfileQRCodeGamepadBackFix)
local FFlagQRCodeCopyUpdates = require(Parent.SharedFlags).FFlagQRCodeCopyUpdates
local FFlagQRCodePageVisualRefresh = require(Parent.SharedFlags).FFlagQRCodePageVisualRefresh
local FStringCanAccessTrustedContactsAmpFeature = require(Parent.SharedFlags).FStringCanAccessTrustedContactsAmpFeature
local FFlagTCPolicyCheckRedirect = require(Parent.SharedFlags).FFlagTCPolicyCheckRedirect
local FStringIsUserInTcEligibleCountryAmpFeature = require(Parent.SharedFlags).FStringIsUserInTcEligibleCountryAmpFeature
local FStringCanAccessTrustedContactsAmpNameSpace = require(Parent.SharedFlags).FStringCanAccessTrustedContactsAmpNameSpace
local AmpApiProvider = require(Parent.AmpUpsell).AmpApiProvider
local AmpEnums = (require(Parent.AmpUpsell)).AmpEnums

return function(a1)
    -- Line: 87
    -- upvalues: useDispatch (val), useAppPolicy (val), useLocalization (val), TextKeys (val), React (val)
    -- upvalues: AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: FFlagProfileQRCodeFixFocusNavigation (val), useIsWideMode (val), useStyle (val), useLastInputMode (val)
    -- upvalues: useFocusGuiObject (val), FFlagProfileQRCodeGamepadBackFix (val), useCloseWithBackButton (val)
    -- upvalues: useProfileShareLink (val), Contexts (val), ProfileSharePolicyEnum (val), Images (val)
    -- upvalues: FFlagQRCodeCopyUpdates (val), FFlagTCPolicyCheckRedirect (val)
    -- upvalues: FStringIsUserInTcEligibleCountryAmpFeature (val), FStringCanAccessTrustedContactsAmpFeature (val)
    -- upvalues: AmpApiProvider (val), FStringCanAccessTrustedContactsAmpNameSpace (val), AmpEnums (val)
    -- upvalues: FFlagQRCodePageVisualRefresh (val), Foundation (val), ProfileQRCodeTopElements (val)
    -- upvalues: VerticalScrollView (val), u127 (val), QRCodeView (val), StyledTextLabel (val), InputLabel (val)
    -- upvalues: InputLabelSize (val), Button (val), ButtonType (val), StandardButtonSize (val)
    -- types: a1: table
    local v1
    local u2 = useDispatch()
    local v2 = useAppPolicy(function(a1) -- Line: 90
        return a1.getWebViewSupport()
    end)
    local v3 = useLocalization({
        learnMore = "Feature.Chat.Action.LearnMore",
        description = TextKeys.ScanQRText,
        descriptionTrustedFriends = TextKeys.TrustedFriendsDescription,
        shareProfileLink = TextKeys.ShareProfileLink,
        copyProfileLink = TextKeys.CopyProfileLink,
    })
    local v4 = {u2}
    local v5 = React.useCallback(
        function()
            -- Line: 102
            -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u2 (val)
            -- upvalues: NavigateDown (upval)
            local v1 = {
                detail = "https://en.help.roblox.com/hc/en-us/articles/37725513985812",
                name = AppPage.GenericWebPage,
                extraProps = {title = ""},
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u2(NavigateDown(v1, nil))
        end,
        v4
    )
    local v6, u27 = React.useState(false)
    local u33 = if not FFlagProfileQRCodeFixFocusNavigation then nil else React.useRef(nil)
    local v7 = useIsWideMode()
    local v8 = useStyle()
    local u41 = if not FFlagProfileQRCodeFixFocusNavigation then nil else useLastInputMode()
    local u45 = if not FFlagProfileQRCodeFixFocusNavigation then nil else useFocusGuiObject()
    local v9 = if not FFlagProfileQRCodeGamepadBackFix then
        nil
    else
        useCloseWithBackButton(nil, a1.onClose)
    local v10 = useProfileShareLink({context = Contexts.ProfileQRCode})
    local hasLoaded = false

    if v10.policy ~= ProfileSharePolicyEnum.Disabled then
        hasLoaded = v10.hasLoaded
    end

    local shareProfileLink = nil
    local v11 = nil

    if v10.policy == ProfileSharePolicyEnum.Share then
        shareProfileLink = v3.shareProfileLink
        v11 = Images["icons/actions/share"]
    elseif v10.policy == ProfileSharePolicyEnum.Copy then
        shareProfileLink = v3.copyProfileLink
        v11 = Images["icons/menu/link"]
    end

    if FFlagProfileQRCodeFixFocusNavigation then
        React.useEffect(
            function() -- Line: 139; upvalues: u45 (val), u33 (val), u41 (val)
                if u45 and u33 and u33.current and u41 == "Focus" then
                    u45(u33.current)
                end
            end,
            {}
        )
    end

    local v12, u110 = React.useState(false)
    local v13, u115 = React.useState(false)

    if FFlagQRCodeCopyUpdates then
        React.useEffect(
            function()
                -- Line: 150
                -- upvalues: FFlagTCPolicyCheckRedirect (upval), FStringIsUserInTcEligibleCountryAmpFeature (upval)
                -- upvalues: FStringCanAccessTrustedContactsAmpFeature (upval), AmpApiProvider (upval)
                -- upvalues: FStringCanAccessTrustedContactsAmpNameSpace (upval), AmpEnums (upval), u110 (val)
                -- upvalues: u115 (val)
                local v1 = if not FFlagTCPolicyCheckRedirect then
                    FStringCanAccessTrustedContactsAmpFeature
                else
                    FStringIsUserInTcEligibleCountryAmpFeature

                if AmpApiProvider.upsellFeatureAccess(
                    v1,
                    {},
                    FStringCanAccessTrustedContactsAmpNameSpace
                ).access
                    == AmpEnums.AccessResponseEnum.Granted then
                    u110(true)
                end

                u115(true)
            end,
            {}
        )
    end

    local createElement = React.createElement
    local v14 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ref = v9}
    local v15 = {
        WidePanel = if not FFlagQRCodePageVisualRefresh or not v7 then
            nil
        else
            React.createElement(
                Foundation.View,
                {tag = "bg-over-media-100", ZIndex = 0, Size = UDim2.fromScale(0.6, 1)}
            ),
        TopElements = React.createElement(
            ProfileQRCodeTopElements,
            {
                appStorageService = a1.appStorageService,
                onClose = a1.onClose,
                openQrCodeScanner = a1.openQrCodeScanner,
                robloxEventReceiver = a1.robloxEventReceiver,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v16 = {
        useAutomaticCanvasSize = true,
        size = if not v7 then UDim2.new(1, 0, 1, -24) else nil,
        canvasSizeY = UDim.new(),
        position = UDim2.new(0, 0, 0, 56),
    }
    local v17 = {}
    local createElement_5 = React.createElement
    local v18 = {AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = u127}
    v18.BackgroundTransparency = if not v7 then 1 else if FFlagQRCodePageVisualRefresh then 1 else 0.7
    v18.Position = UDim2.fromScale(0, 0)
    local v19 = if not v7 then UDim2.fromScale(1, 1) else UDim2.fromScale(0.6, 1)
    v18.Size = v19
    v18.BorderSizePixel = 0
    v18[React.Change.AbsoluteSize] = (React.useCallback(function(a1) -- Line: 197; upvalues: u27 (val)
        if 450 <= a1.AbsoluteSize.Y then
            u27(true)
            return
        end

        u27(false)
    end))
    v19 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
            }
        ),
    }
    local createElement_7 = React.createElement
    local v20 = {BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.Y}
    local v21 = if not v7 then UDim2.new(1, 0, 0.5, 0) else UDim2.new(1, 0, 1, -56)
    v20.Size = v21
    v21 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    v21.Padding = React.createElement(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, 24),
            PaddingRight = UDim.new(0, 24),
            PaddingBottom = UDim.new(0, 24),
            PaddingLeft = UDim.new(0, 24),
        }
    )
    v21.QRCodeView = React.createElement(
        QRCodeView,
        {layoutOrder = 1, isSmallScreen = v6}
    )
    local createElement_11 = React.createElement
    local v22 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromOffset(0, if not v6 then 24 else 12),
    }
    v21.Spacer1 = createElement_11("Frame", v22)

    if not FFlagQRCodeCopyUpdates or v13 ~= false then
        local createElement_13 = React.createElement
        v22 = {layoutOrder = 3, lineHeight = 1, fluidSizing = false, richText = false}
        local descriptionTrustedFriends = if not FFlagQRCodeCopyUpdates then
            v3.description
        else
            if not v12 then v3.description else v3.descriptionTrustedFriends
        v22.text = descriptionTrustedFriends
        v22.fontStyle = v8.Font.CaptionBody
        v22.colorStyle = v8.Theme.TextDefault
        local v23 = if not FFlagQRCodeCopyUpdates then
            UDim2.new(1, 0, 0, 0)
        else
            if not v12 then UDim2.new(1, 0, 0, 0) else UDim2.new(0, 304, 0, 0)
        v22.size = v23
        v22.automaticSize = Enum.AutomaticSize.Y
        v22.textXAlignment = if not FFlagQRCodeCopyUpdates then
            Enum.TextXAlignment.Center
        else
            if not v12 then Enum.TextXAlignment.Center else Enum.TextXAlignment.Left
        v22.textYAlignment = if not FFlagQRCodeCopyUpdates then
            Enum.TextYAlignment.Center
        else
            if not v12 then Enum.TextYAlignment.Center else Enum.TextYAlignment.Top
        v1 = createElement_13(StyledTextLabel, v22)
    else
        v1 = React.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.new(0, 304, 0, 45)}
        )
    end

    v21.Description = v1
    v21.LearnMoreWebLink = if not v2 then
        nil
    else
        if not FFlagQRCodeCopyUpdates then
            if not FFlagQRCodeCopyUpdates or not v12 then
                React.createElement(
                    InputLabel,
                    {
                        LayoutOrder = 4,
                        tag = "auto-y size-full-0",
                        RichText = true,
                        Text = ("<u>%*</u>"):format(v3.learnMore),
                        size = InputLabelSize.Small,
                        onActivated = v5,
                    }
                )
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        LayoutOrder = 4,
                        Size = UDim2.new(0, 304, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    {
                        Layout = React.createElement(
                            "UIListLayout",
                            {
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                            }
                        ),
                        LearnMoreWebLink = React.createElement(
                            InputLabel,
                            {
                                tag = "auto-y size-full-0 text-align-x-left",
                                RichText = true,
                                Text = ("<u>%*</u>"):format(v3.learnMore),
                                size = InputLabelSize.Small,
                                onActivated = v5,
                            }
                        ),
                    }
                )
        else
            if v13 == false then
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 4,
                        Size = UDim2.new(0, 304, 0, 15),
                    }
                )
            else
                if not FFlagQRCodeCopyUpdates or not v12 then
                    React.createElement(
                        InputLabel,
                        {
                            LayoutOrder = 4,
                            tag = "auto-y size-full-0",
                            RichText = true,
                            Text = ("<u>%*</u>"):format(v3.learnMore),
                            size = InputLabelSize.Small,
                            onActivated = v5,
                        }
                    )
                else
                    React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            LayoutOrder = 4,
                            Size = UDim2.new(0, 304, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        },
                        {
                            Layout = React.createElement(
                                "UIListLayout",
                                {
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    VerticalAlignment = Enum.VerticalAlignment.Top,
                                }
                            ),
                            LearnMoreWebLink = React.createElement(
                                InputLabel,
                                {
                                    tag = "auto-y size-full-0 text-align-x-left",
                                    RichText = true,
                                    Text = ("<u>%*</u>"):format(v3.learnMore),
                                    size = InputLabelSize.Small,
                                    onActivated = v5,
                                }
                            ),
                        }
                    )
    v21.ProfileShareButtonContainer = if not hasLoaded then
        nil
    else
        React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                LayoutOrder = 5,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.fromScale(1, 0),
            },
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {HorizontalAlignment = Enum.HorizontalAlignment.Center}
                ),
                UIPadding = React.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 24), PaddingBottom = UDim.new(0, 24)}
                ),
                ProfileShareButton = React.createElement(
                    Button,
                    {
                        maxWidth = 304,
                        buttonType = ButtonType.PrimarySystem,
                        standardSize = StandardButtonSize.Regular,
                        text = shareProfileLink,
                        icon = v11,
                        onActivated = v10.onActivated,
                        ref = if not FFlagProfileQRCodeFixFocusNavigation then nil else u33,
                    }
                ),
            }
        )
    v21.UISizeConstraint = React.createElement(
        "UISizeConstraint",
        {MinSize = Vector2.new(0, 420)}
    )
    v19.Content = createElement_7("Frame", v20, v21)
    v19.Gradient = React.createElement(
        "UIGradient",
        {
            Rotation = 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, v8.Theme.BackgroundContrast.Color),
                (ColorSequenceKeypoint.new(1, v8.Theme.BackgroundContrast.Color)),
            }),
            Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4), (NumberSequenceKeypoint.new(1, 0))}),
        }
    )
    v17.GradientBackground = createElement_5("Frame", v18, v19)
    v15.VerticalScrollView = createElement_4(VerticalScrollView, v16, v17)

    return createElement("Frame", v14, v15)
end