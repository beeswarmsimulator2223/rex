-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.EditProfileImage
-- Decompile time: 16.22 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local ScrollView = Foundation.ScrollView
local Visibility = Foundation.Enums.Visibility
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FocusNavigatorWrapper = require(script.Parent.FocusNavigatorWrapper)
local CombinedCarouselsContent = require(script.Parent.CombinedCarouselsContent)
local ExpandedEmotesGridContent = require(script.Parent.ExpandedEmotesGridContent)
local AssetGridScrollSection = require(script.Parent.AssetGridScrollSection)
local EditProfileImageFooter = require(script.Parent.EditProfileImageFooter)
local EditProfileImageActionsContext = require(AvatarExperienceProfilePictureEditor.Context.EditProfileImageActionsContext)
local useGuiInset = require(AvatarExperienceProfilePictureEditor.Hooks.useGuiInset).useGuiInset
local useEditProfileImageLayout = require(AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageLayout).useEditProfileImageLayout
local useEditProfileImageViewModel = require(AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageViewModel)
local FramesPlusUpsellBar = require(script.Parent.FramesPlusUpsellBar)
local RobloxPlusUpsellBanner = require(Parent.RobloxSubscriptionPurchaseApp).Components.RobloxPlusUpsellBanner
local FFlagProfileFramesUpsellFreeTrial = require(AvatarExperienceProfilePictureEditor.Flags.FFlagProfileFramesUpsellFreeTrial)
local RotatableAvatarPreview = require(script.Parent.RotatableAvatarPreview)
local Enums = require(AvatarExperienceProfilePictureEditor.Common.Enums)
local Constants = require(AvatarExperienceProfilePictureEditor.Constants)
local TextKeys = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAXEnableProfileTab = SharedFlags.FFlagAXEnableProfileTab
local FFlagSplitPaneProfileEditFillPane = SharedFlags.FFlagSplitPaneProfileEditFillPane
local FFlagEditProfileImageR15UpgradePrompt = SharedFlags.FFlagEditProfileImageR15UpgradePrompt
local EditProfileImageAnalytics = require(AvatarExperienceProfilePictureEditor.Analytics.EditProfileImageAnalytics)

local function renderFramesPlusUpsellBanner(a1) -- Line: 45; upvalues: React (val), FramesPlusUpsellBar (val)
    return React.createElement(
        FramesPlusUpsellBar,
        {
            layoutOrder = a1.LayoutOrder,
            actionText = a1.actionText,
            onSubscribeActivated = a1.onActivated,
        }
    )
end

local function createSplitLayout(a1, a2)
    -- Line: 88
    -- upvalues: React (val), View (val), Constants (val)
    -- types: a1: table, a2: number
    local createElement = React.createElement
    local v1 = {}
    v1[a1.activeView] = a1.options
    local v2 = createElement(
        View,
        {tag = "col grow size-full-0", LayoutOrder = 2},
        v1
    )

    return {
        Preview = React.createElement(
            View,
            {
                tag = "align-x-center position-top-right anchor-top-right",
                ZIndex = 0,
                Size = UDim2.new(1 - Constants.SplitControlsPaneWidthScale, 0, 0, a2),
            },
            {AvatarPreview = a1.avatarPreview}
        ),
        LeftPane = React.createElement(
            View,
            {
                tag = "col size-full-full bg-surface-0",
                LayoutOrder = 1,
                ZIndex = 1,
                Size = UDim2.fromScale(Constants.SplitControlsPaneWidthScale, 1),
            },
            {Header = a1.header, Options = v2, Footer = a1.footer}
        ),
        CloseButton = if a1.header then nil else a1.closeButton,
    }
end

local function createStackedLayout(a1, a2, a3)
    -- Line: 122
    -- upvalues: React (val), View (val), ScrollView (val), Visibility (val)
    -- types: a1: table, a2: number, a3: number
    local v1
    local v2 = {}
    local createElement = React.createElement
    local v3 = {TitleHeader = a1.header}
    local createElement_2 = React.createElement
    local v4 = {}
    local createElement_3 = React.createElement
    local v5 = {
        PreviewClipHost = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Size = UDim2.fromOffset(a2, a3),
            },
            {AvatarPreview = a1.avatarPreview}
        ),
    }
    v4.ProfilePhotoRow = createElement_3(
        View,
        {tag = "align-x-center size-full-0 auto-y", LayoutOrder = 1},
        v5
    )
    v3.Preview = createElement_2(
        View,
        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 2},
        v4
    )

    if a1.activeView ~= "emotes" then
        local createElement_6 = React.createElement
        local v6 = {
            testId = "portrait-scroll-body",
            tag = "grow size-full-0",
            LayoutOrder = 3,
            selection = {Selectable = false},
            scroll = {
                ScrollingDirection = Enum.ScrollingDirection.Y,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.fromScale(0, 0),
                scrollBarVisibility = Visibility.Auto,
            },
        }
        v4 = {}
        local createElement_7 = React.createElement
        v5 = {}
        v5[a1.activeView] = a1.options
        v4.Content = createElement_7(
            View,
            {tag = "col size-full-0 auto-y"},
            v5
        )
        v1 = createElement_6(ScrollView, v6, v4)
    else
        v1 = React.createElement(
            View,
            {testId = "virtualized-emotes-body", tag = "col grow size-full-0", LayoutOrder = 3},
            {Emotes = a1.options}
        )
    end

    v3.ScrollBody = v1
    v3.Footer = a1.footer
    v2.StackedContent = createElement(
        View,
        {tag = "col size-full-full"},
        v3
    )
    v2.CloseButton = a1.closeButton

    return v2
end

local function EditProfileImageBody(a1)
    -- Line: 202
    -- upvalues: useTokens (val), useGuiInset (val), TextKeys (val), FFlagProfileFramesUpsellFreeTrial (val)
    -- upvalues: useLocalization (val), useEditProfileImageLayout (val), FFlagSplitPaneProfileEditFillPane (val)
    -- upvalues: useEditProfileImageViewModel (val), FFlagEditProfileImageR15UpgradePrompt (val), React (val)
    -- upvalues: EditProfileImageAnalytics (val), Enums (val), RobloxPlusUpsellBanner (val)
    -- upvalues: renderFramesPlusUpsellBanner (val), FramesPlusUpsellBar (val), Constants (val)
    -- upvalues: AssetGridScrollSection (val), IconName (val), View (val), ExpandedEmotesGridContent (val)
    -- upvalues: CombinedCarouselsContent (val), EditProfileImageFooter (val), RotatableAvatarPreview (val)
    -- upvalues: IconButton (val), IconSize (val), ButtonVariant (val), Foundation (val), Text (val)
    -- upvalues: createSplitLayout (val), createStackedLayout (val), FocusNavigatorWrapper (val), RoactNavigation (val)
    -- upvalues: FFlagAXEnableProfileTab (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useGuiInset()
    local v4 = {editProfilePicture = TextKeys.EditProfilePicture}

    if FFlagProfileFramesUpsellFreeTrial then
        v4.profileFramesUnlockBanner = TextKeys.ProfileFramesUnlockBanner
        v4.subscribe = TextKeys.Subscribe
        v4.tryItForFree = TextKeys.TryItForFree
    end

    local v5 = useLocalization(v4)
    local v6 = a1.showCloseButton ~= false
    local v7 = useEditProfileImageLayout({
        guiInset = v3,
        containerSize = if not FFlagSplitPaneProfileEditFillPane then nil else a1.containerSize,
    })
    local cutoutFieldOfViewDeg = v7.cutoutFieldOfViewDeg
    local v8 = useEditProfileImageViewModel({
        mode = a1.mode,
        initialFrameAssetId = a1.initialFrameAssetId,
        initialFrameSelectionRequestId = a1.initialFrameSelectionRequestId,
        onClose = a1.onClose,
        onSaveSuccess = a1.onSaveSuccess,
        cutoutFieldOfViewDeg = cutoutFieldOfViewDeg,
    })
    local navigation = v8.navigation
    local emotes = v8.emotes
    local frames = v8.frames
    local preview = v8.preview
    local footer = v8.footer
    local activeView = navigation.activeView
    local onSelect = emotes.onSelect

    if FFlagEditProfileImageR15UpgradePrompt then
        local accountRigType = a1.accountRigType
        local useCallback = React.useCallback
        local v9 = {
            accountRigType,
            emotes.selectedEmoteId,
            emotes.onSelect,
            a1.onPromptR15Upgrade,
        }
        onSelect = useCallback(
            function(a1_2) -- Line: 241; upvalues: a1 (val), accountRigType (val), emotes (val); types: a1_2: string
                local onPromptR15Upgrade = a1.onPromptR15Upgrade

                if accountRigType == Enum.HumanoidRigType.R6
                    and a1_2 ~= emotes.selectedEmoteId
                    and onPromptR15Upgrade then
                    onPromptR15Upgrade(function() -- Line: 248; upvalues: emotes (upval), a1_2 (val)
                        emotes.onSelect(a1_2)
                    end)
                    return
                end

                emotes.onSelect(a1_2)
            end,
            v9
        )
    end

    local useEffect = React.useEffect
    local v10 = {a1.mode}

    useEffect(
        function() -- Line: 264; upvalues: EditProfileImageAnalytics (upval), a1 (val)
            EditProfileImageAnalytics.logPageView({mode = a1.mode})
        end,
        v10
    )

    local useCallback_2 = React.useCallback
    v10 = {a1.mode, activeView, navigation.onLeaveScreen}
    local v11 = useCallback_2(
        function()
            -- Line: 268
            -- upvalues: EditProfileImageAnalytics (upval), a1 (val), activeView (val), navigation (val)
            EditProfileImageAnalytics.logClose({mode = a1.mode, activeView = activeView})
            navigation.onLeaveScreen()
        end,
        v10
    )
    local v12 = a1.mode == Enums.EditProfileImageMode.FramesOnly
    v10 = if not frames.shouldShowUpsell then
        nil
    else
        if not FFlagProfileFramesUpsellFreeTrial then
            React.createElement(
                FramesPlusUpsellBar,
                {
                    onSubscribeActivated = function() -- Line: 292; upvalues: frames (val)
                        frames.onOpenSubscriptionUpsell("banner")
                    end,
                }
            )
        else
            React.createElement(
                RobloxPlusUpsellBanner,
                {
                    showPlusIcon = true,
                    testId = "FramesPlusUpsellBar",
                    message = v5.profileFramesUnlockBanner,
                    subscribeText = v5.subscribe,
                    freeTrialText = v5.tryItForFree,
                    onActivated = function() -- Line: 284; upvalues: frames (val)
                        frames.onOpenSubscriptionUpsell("banner")
                    end,
                    renderBanner = renderFramesPlusUpsellBanner,
                }
            )
    local cutoutTopOffset = v7.cutoutTopOffset
    local cutoutSize = v7.cutoutSize
    local previewHeight = v7.previewHeight
    local visiblePreviewHeight = v7.visiblePreviewHeight
    local previewWidth = v7.previewWidth
    local safeWidth_2 = if not (v7.mode == "split") then
        v7.safeWidth
    else
        math.floor(v7.safeWidth * Constants.SplitControlsPaneWidthScale + 0.5)
    local closeButtonTopOffset = v7.closeButtonTopOffset
    local onTitleBack = if not v12 then navigation.onTitleBack else if not v1 then nil else v11
    local v13 = if activeView ~= "frames" then
        if activeView ~= "emotes" then
            React.createElement(
                CombinedCarouselsContent,
                {
                    layoutOrder = 3,
                    tileSize = 96,
                    showFrames = frames.show,
                    useInternalScroll = v1,
                    emoteItems = emotes.items,
                    emotesLoading = emotes.isLoading,
                    emotesError = emotes.hasError,
                    onRetryEmotes = emotes.onRetry,
                    selectedEmoteId = emotes.selectedEmoteId,
                    onSelectEmote = onSelect,
                    onExpandEmotes = navigation.onExpandEmotes,
                    frameItems = frames.items,
                    framesLoading = frames.isLoading,
                    framesError = frames.hasError,
                    onRetryFrames = frames.onRetry,
                    selectedFrameId = frames.selectedFrameId,
                    onSelectFrame = frames.onSelect,
                    onExpandFrames = navigation.onExpandFrames,
                    framesBannerComponent = v10,
                }
            )
        else
            React.createElement(
                ExpandedEmotesGridContent,
                {
                    layoutOrder = 3,
                    tileSize = 96,
                    containerWidth = safeWidth_2,
                    onTitleBack = onTitleBack,
                    useInternalScroll = v1,
                    ownedEmoteItems = emotes.ownedItems,
                    recommendedEmoteItems = emotes.recommendedItems,
                    emotesLoading = emotes.isLoading,
                    emotesError = emotes.hasError,
                    hasMoreEmotes = emotes.hasMore,
                    isLoadingMoreEmotes = emotes.isLoadingMore,
                    hasLoadMoreEmotesError = emotes.hasLoadMoreError,
                    onMoreEmotes = emotes.onMore,
                    onRetryEmotes = emotes.onRetry,
                    selectedEmoteId = emotes.selectedEmoteId,
                    onSelectEmote = onSelect,
                }
            )
    else
        if not frames.show then
            React.createElement(
                View,
                {tag = "size-full-0", LayoutOrder = 3}
            )
        else
            React.createElement(
                AssetGridScrollSection,
                {
                    layoutOrder = 3,
                    title = frames.localizedTitle,
                    titleLeadingIconName = IconName.RobloxPlus,
                    onTitleBack = onTitleBack,
                    useInternalScroll = v1,
                    gridProps = {
                        tileSize = 96,
                        items = frames.items,
                        isLoading = frames.isLoading,
                        hasError = frames.hasError,
                        onRetry = frames.onRetry,
                        bannerComponent = v10,
                        selectedId = frames.selectedFrameId,
                        onSelect = frames.onSelect,
                        containerWidth = safeWidth_2,
                    },
                }
            )
    local v14 = React.createElement(
        EditProfileImageFooter,
        {
            layoutOrder = 4,
            footerCta = footer.cta,
            isSaving = footer.isSaving,
            localizedSubscribeLabel = footer.subscribeLabel,
            localizedSaveLabel = footer.saveLabel,
            selectedEmoteId = emotes.selectedEmoteId,
            onSave = footer.onSave,
            onOpenProfileFramesSubscriptionUpsell = frames.onOpenSubscriptionUpsell,
            renderRecommendedEmotePurchaseFooter = a1.renderRecommendedEmotePurchaseFooter,
        }
    )
    local v15 = React.createElement(
        RotatableAvatarPreview,
        {
            fillContainer = false,
            userId = preview.localUserId or "",
            width = previewWidth,
            height = previewHeight,
            cutoutSize = cutoutSize,
            cutoutTopOffset = cutoutTopOffset,
            isCameraControlBarDisabled = not v1,
            fieldOfViewDeg = Constants.CameraFieldOfViewDeg,
            fieldOfViewForDistanceScaleDeg = cutoutFieldOfViewDeg,
            distanceScale = preview.distanceScale,
            committedYRotDeg = preview.yRotDeg,
            emoteAssetId = emotes.selectedEmoteId,
            rigTypeOverride = if not FFlagEditProfileImageR15UpgradePrompt then nil else a1.accountRigType,
            frameImage = frames.selectedImage,
            onYRotDegChanged = preview.onYRotDegChanged,
            onDistanceScaleChanged = preview.onDistanceScaleChanged,
        }
    )
    local v16 = not v12 and not navigation.onTitleBack
    local createElement_8 = React.createElement
    local v17 = {isCircular = true}
    local ChevronLargeLeft = if not v12 then IconName.X else IconName.ChevronLargeLeft
    v17.icon = ChevronLargeLeft
    v17.size = IconSize.Medium
    v17.variant = ButtonVariant.Utility
    v17.onActivated = v11
    local v18 = createElement_8(IconButton, v17)
    local v19 = if not v6 or v1 or not v16 and not v12 then
        nil
    else
        React.createElement(
            View,
            {
                tag = "position-top-left auto-xy",
                ZIndex = 10,
                Position = if not v1 then nil else UDim2.fromScale(Constants.SplitControlsPaneWidthScale, 0),
                ref = navigation.closeButtonRef,
                padding = {
                    top = UDim.new(0, closeButtonTopOffset),
                    left = UDim.new(0, v2.Padding.XLarge),
                },
            },
            {Button = v18}
        )
    local HeaderBar = Foundation.HeaderBar
    local v20 = {
        activeView = activeView,
        avatarPreview = v15,
        closeButton = v19,
        header = if not v1 or not v16 or not v6 then
            nil
        else
            React.createElement(
                View,
                {tag = "size-full-0 auto-y", LayoutOrder = 1, ref = navigation.closeButtonRef},
                {
                    Bar = React.createElement(
                        HeaderBar.Root,
                        nil,
                        {
                            Leading = React.createElement(
                                HeaderBar.Leading,
                                nil,
                                {
                                    Actions = React.createElement(
                                        HeaderBar.Actions,
                                        {
                                            actions = {
                                                {id = "close", icon = IconName.X, onActivated = v11},
                                            },
                                        }
                                    ),
                                    Title = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-heading-small content-emphasis",
                                            Text = v5.editProfilePicture,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        footer = v14,
        options = v13,
    }

    return React.createElement(
        FocusNavigatorWrapper,
        {onClose = navigation.onBack},
        {
            NavigationEvents = React.createElement(
                RoactNavigation.NavigationEvents,
                {onDidFocus = navigation.onDidFocus}
            ),
            Root = React.createElement(
                View,
                {
                    tag = if not FFlagAXEnableProfileTab then
                        if not v1 then "size-full-full bg-surface-0" else "size-full-full"
                    else
                        {["bg-surface-0"] = not v1, ["size-full-full"] = true},
                },
                if not v1 then createStackedLayout(v20, previewWidth, visiblePreviewHeight) else createSplitLayout(v20, previewHeight)
            ),
        }
    )
end

return function(a1)
    -- Line: 505
    -- upvalues: React (val), EditProfileImageActionsContext (val), EditProfileImageBody (val)
    -- upvalues: FFlagSplitPaneProfileEditFillPane (val)
    -- types: a1: table
    return React.createElement(
        EditProfileImageActionsContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 507; upvalues: a1 (val)
                    return {
                        onOpenEmoteDetails = a1.onOpenEmoteDetails,
                        onPrepareRecommendedEmotePurchase = a1.onPrepareRecommendedEmotePurchase,
                        onShopForMoreEmotes = a1.onShopForMoreEmotes,
                    }
                end,
                {
                    a1.onOpenEmoteDetails,
                    a1.onPrepareRecommendedEmotePurchase,
                    a1.onShopForMoreEmotes,
                }
            ),
        },
        React.createElement(
            EditProfileImageBody,
            {
                mode = a1.mode,
                initialFrameAssetId = a1.initialFrameAssetId,
                initialFrameSelectionRequestId = a1.initialFrameSelectionRequestId,
                showCloseButton = a1.showCloseButton,
                onClose = a1.onClose,
                onSaveSuccess = a1.onSaveSuccess,
                onPromptR15Upgrade = a1.onPromptR15Upgrade,
                accountRigType = a1.accountRigType,
                renderRecommendedEmotePurchaseFooter = a1.renderRecommendedEmotePurchaseFooter,
                containerSize = if not FFlagSplitPaneProfileEditFillPane then nil else a1.containerSize,
            }
        )
    )
end