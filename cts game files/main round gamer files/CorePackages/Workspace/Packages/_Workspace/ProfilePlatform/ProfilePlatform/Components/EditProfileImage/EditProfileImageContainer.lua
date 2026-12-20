-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.EditProfileImage.EditProfileImageContainer
-- Decompile time: 23.00 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local RoactUtils = require(Parent.RoactUtils)
local NavigationRodux = require(Parent.NavigationRodux)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local AvatarExperienceProfilePictureEditor = require(Parent.AvatarExperienceProfilePictureEditor)
local EditProfileImage = AvatarExperienceProfilePictureEditor.EditProfileImage
local Enums = AvatarExperienceProfilePictureEditor.Enums
local closeProfilePictureEditor = AvatarExperienceProfilePictureEditor.closeProfilePictureEditor
local showEditProfileImageToast = AvatarExperienceProfilePictureEditor.showEditProfileImageToast
local Enums_2 = require(ProfilePlatform.Common.Enums)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local FFlagEditProfileImageR15UpgradePrompt = require(Parent.SharedFlags).FFlagEditProfileImageR15UpgradePrompt
local FFlagEditProfileFramesEnabled = require(Parent.SharedFlags).FFlagEditProfileFramesEnabled
local FFlagEditProfileFramesImpression = require(Parent.EditProfile).Flags.FFlagEditProfileFramesImpression
local FFlagSignalsNavP3hMisc = require(Parent.SharedFlags).FFlagSignalsNavP3hMisc
local FFlagProfilePlatformExitStandaloneEditor = require(Parent.SharedFlags).FFlagProfilePlatformExitStandaloneEditor
local FFlagSplitPaneProfileEditFillPane = require(Parent.SharedFlags).FFlagSplitPaneProfileEditFillPane
local SplitPane = if not FFlagSplitPaneProfileEditFillPane then nil else require(Parent.SplitPane)
local useReportFramesImpression = require(ProfilePlatform.Hooks.useReportFramesImpression)
local View = Foundation.View
local useScreenSize = RobloxAppHooks.useScreenSize
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local Signals = require(Parent.Signals)
local Selectors = NavigationRodux.Selectors
local GetLegacyNavigationStore = NavigationRodux.GetLegacyNavigationStore
local AppPage = RobloxAppEnums.AppPage
local u102 = game:DefineFastFlag("AXEditProfileImageFillCardHeight", false)

local function isAppItemDetailsPage(a1) -- Line: 44; upvalues: AppPage (val); types: a1: string
    local v1 = true

    if a1 ~= AppPage.AvatarExperienceWrapper then
        v1 = a1 == AppPage.AvatarExperienceWrapperTransparent
    end

    return v1
end

return function(a1)
    -- Line: 57
    -- upvalues: useProfileWrapperContext (val), useScreenSize (val), useSelector (val), FFlagSignalsNavP3hMisc (val)
    -- upvalues: React (val), Signals (val), GetLegacyNavigationStore (val), AppPage (val), useSignalState (val)
    -- upvalues: Selectors (val), useDispatch (val), FFlagSplitPaneProfileEditFillPane (val), SplitPane (val)
    -- upvalues: FFlagProfilePlatformExitStandaloneEditor (val), closeProfilePictureEditor (val)
    -- upvalues: showEditProfileImageToast (val), Enums_2 (val), FFlagEditProfileImageR15UpgradePrompt (val)
    -- upvalues: FFlagEditProfileFramesImpression (val), FFlagEditProfileFramesEnabled (val)
    -- upvalues: useReportFramesImpression (val), Enums (val), View (val), u102 (val), EditProfileImage (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local u2 = useProfileWrapperContext()
    local renderRecommendedEmotePurchaseFooter = u2.renderRecommendedEmotePurchaseFooter

    assert(renderRecommendedEmotePurchaseFooter, "Edit Profile Image requires a host purchase-footer renderer")

    local v5 = useScreenSize()
    local v6 = useSelector(function(a1) -- Line: 62
        return a1.GlobalGuiInset
    end)

    if not FFlagSignalsNavP3hMisc then
        local v7 = useSelector(Selectors.selectCurrentPageName)
        v3 = true

        if v7 ~= AppPage.AvatarExperienceWrapper then
            v3 = v7 == AppPage.AvatarExperienceWrapperTransparent
        end
    else
        v3 = useSignalState(
            (React.useMemo(
                function() -- Line: 69; upvalues: Signals (upval), GetLegacyNavigationStore (upval), AppPage (upval)
                    return Signals.createComputed(function(a1)
                        -- Line: 70
                        -- upvalues: GetLegacyNavigationStore (upval), AppPage (upval)
                        local v1 = GetLegacyNavigationStore(false).getCurrentPageName(a1)
                        local v2 = true

                        if v1 ~= AppPage.AvatarExperienceWrapper then
                            v2 = v1 == AppPage.AvatarExperienceWrapperTransparent
                        end

                        return v2
                    end)
                end,
                {}
            ))
        )
    end

    local u36 = useDispatch()
    local v8 = math.max(0, v5.X - v6.left - v6.right)
    local v9 = nil

    if FFlagSplitPaneProfileEditFillPane then
        local v10 = SplitPane.SplitPaneStore.getStore()
        local v11 = useSignalState(v10.getSupportPaneModeIfActive)
        v1 = useSignalState(v10.getSupportWidthFraction)
        v2 = false

        if v11 ~= nil then
            v2 = SplitPane.SplitPaneVariant.getProfileSplitPaneEligibility(v11) ~= nil
        end

        if v2 then
            v9 = Vector2.new(if v11 ~= SplitPane.SupportPaneMode.Expanded then v5.X * v1 else v8, v5.Y)
        end
    end

    local closeProfileRoute = if not FFlagProfilePlatformExitStandaloneEditor then
        nil
    else
        u2.navigateTo.closeProfileRoute
    local useCallback = React.useCallback
    v2 = {a1.navigation, closeProfileRoute}
    local u107 = useCallback(
        function() -- Line: 104; upvalues: closeProfileRoute (val), closeProfilePictureEditor (upval), a1 (val)
            if closeProfileRoute then
                closeProfileRoute()
                return
            end

            closeProfilePictureEditor(a1.navigation)
        end,
        v2
    )
    local v12 = {u36, u107}
    v1 = React.useCallback(
        function() -- Line: 112; upvalues: showEditProfileImageToast (upval), u36 (val), u107 (val)
            showEditProfileImageToast.showSaveSuccessToast(u36)
            u107()
        end,
        v12
    )
    local useCallback_3 = React.useCallback
    local v13 = {u2.navigateTo}
    v2 = useCallback_3(
        function(a1) -- Line: 117; upvalues: u2 (val), Enums_2 (upval); types: a1: string
            local navigateTo = u2.navigateTo
            local v1 = {mountAnimation = true}

            if navigateTo.itemOrBundleDetails then
                navigateTo.itemOrBundleDetails(a1, Enums_2.ItemTypes.Asset, v1)
                return
            end

            navigateTo.itemDetails(a1, v1)
        end,
        v13
    )
    local useCallback_4 = React.useCallback
    local v14 = {u2.navigateTo}
    v12 = useCallback_4(
        function(a1) -- Line: 128; upvalues: u2 (val), Enums_2 (upval); types: a1: string
            local preparePurchaseItem = u2.navigateTo.preparePurchaseItem

            if preparePurchaseItem then
                preparePurchaseItem(a1, Enums_2.ItemTypes.Asset)
            end
        end,
        v14
    )
    local useCallback_5 = React.useCallback
    local v15 = {u2.navigateTo}
    v13 = useCallback_5(
        function() -- Line: 135; upvalues: u2 (val)
            local shopForMoreEmotes = u2.navigateTo.shopForMoreEmotes

            if shopForMoreEmotes then
                shopForMoreEmotes()
            end
        end,
        v15
    )
    v14 = nil

    if FFlagEditProfileImageR15UpgradePrompt then
        local useCallback_6 = React.useCallback
        local v16 = {u2.navigateTo}
        v14 = useCallback_6(
            function(a1) -- Line: 144; upvalues: u2 (val); types: a1: function
                local promptR15Upgrade = u2.navigateTo.promptR15Upgrade

                if promptR15Upgrade then
                    promptR15Upgrade(a1)
                end
            end,
            v16
        )
    end

    if FFlagEditProfileFramesImpression and FFlagEditProfileFramesEnabled then
        useReportFramesImpression()
    end

    local Default = if not a1.navigation.getParam then
        Enums.EditProfileImageMode.Default
    else
        a1.navigation.getParam("mode", Enums.EditProfileImageMode.Default)
    local createElement = React.createElement
    local v17 = {tag = "bg-surface-0"}
    local v18 = if not FFlagSplitPaneProfileEditFillPane then
        if not u102 then UDim2.fromOffset(v8, v5.Y) else UDim2.new(0, v8, 1, 0)
    else
        if not u102 then UDim2.fromOffset(v8, v5.Y) else UDim2.new(0, v8, 1, 0)
    v17.Size = v18
    v17.padding = {bottom = UDim.new(0, v6.bottom)}
    v18 = {}
    local createElement_2 = React.createElement
    local v19 = {}
    local createElement_3 = React.createElement
    local v20 = {
        mode = Default,
        onClose = u107,
        onSaveSuccess = v1,
        onOpenEmoteDetails = v2,
        onPrepareRecommendedEmotePurchase = v12,
        onShopForMoreEmotes = v13,
        onPromptR15Upgrade = v14,
    }
    v20.accountRigType = if not FFlagEditProfileImageR15UpgradePrompt then nil else u2.accountRigType
    v20.renderRecommendedEmotePurchaseFooter = renderRecommendedEmotePurchaseFooter
    v20.containerSize = if not FFlagSplitPaneProfileEditFillPane then nil else if not v4 then nil else v9
    v19.EditProfileImage = createElement_3(EditProfileImage, v20)
    v18.Content = createElement_2(
        View,
        {tag = "size-full-full"},
        v19
    )
    v18.DetailsInputBlocker = if not v3 then
        nil
    else
        React.createElement(
            View,
            {tag = "position-top-left size-full", ZIndex = 10, Active = true}
        )

    return createElement(View, v17, v18)
end