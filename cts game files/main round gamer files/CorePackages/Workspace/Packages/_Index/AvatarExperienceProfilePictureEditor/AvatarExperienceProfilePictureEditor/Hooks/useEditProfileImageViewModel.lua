-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageViewModel
-- Decompile time: 9.24 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local FFlagEditProfileFramesEnabled = require(Parent.SharedFlags).FFlagEditProfileFramesEnabled
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local Localization = require(Parent.Localization)
local RoactUtils = require(Parent.RoactUtils)
local useProfileFrames = require(AvatarExperienceProfilePictureEditor.Hooks.useProfileFrames)
local useUserAvatarConfigurations = require(AvatarExperienceProfilePictureEditor.Hooks.useUserAvatarConfigurations)
local useProfileFramesGating = require(AvatarExperienceProfilePictureEditor.Hooks.useProfileFramesGating)
local useEditProfileImageDraft = require(AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageDraft)
local useEditProfileImageEmotes = require(AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageEmotes)
local useEditProfileImageNavigation = require(AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageNavigation)
local useEditProfileImageSave = require(AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageSave)
local useFocusOnMountEffect = require(Parent.AvatarExperienceCommon).Hooks.useFocusOnMountEffect
local openProfileFramesSubscriptionUpsell = require(AvatarExperienceProfilePictureEditor.Utils.openProfileFramesSubscriptionUpsell)
local editProfileImageHelpers = require(AvatarExperienceProfilePictureEditor.Utils.editProfileImageHelpers)
local buildEditProfileImageAssetItems = require(AvatarExperienceProfilePictureEditor.Utils.buildEditProfileImageAssetItems)

require(AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerTile)

local EditProfileImageAnalytics = require(AvatarExperienceProfilePictureEditor.Analytics.EditProfileImageAnalytics)
require(AvatarExperienceProfilePictureEditor.Common.Enums)

local Constants = require(AvatarExperienceProfilePictureEditor.Constants)
local TextKeys = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 111
    -- upvalues: useDispatch (val), useLocalUserId (val), useUserAvatarConfigurations (val), useProfileFrames (val)
    -- upvalues: useProfileFramesGating (val), React (val), useEditProfileImageDraft (val)
    -- upvalues: useEditProfileImageNavigation (val), useEditProfileImageEmotes (val), HttpService (val)
    -- upvalues: Constants (val), EditProfileImageAnalytics (val), openProfileFramesSubscriptionUpsell (val)
    -- upvalues: useLocalization (val), TextKeys (val), buildEditProfileImageAssetItems (val)
    -- upvalues: useEditProfileImageSave (val), FFlagEditProfileFramesEnabled (val), editProfileImageHelpers (val)
    -- upvalues: useFocusOnMountEffect (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1 = useLocalUserId()
    local v2, v3, v4 = useUserAvatarConfigurations(v1)
    local u11 = useProfileFrames()
    local u13 = useProfileFramesGating()
    local v5 = u13.shouldShowFrames == true
    local useMemo = React.useMemo
    local v6 = {a1.initialFrameAssetId, u11.frameItems}
    local v7 = useMemo(
        function() -- Line: 118; upvalues: a1 (val), u11 (val)
            if a1.initialFrameAssetId == nil then
                return false
            end

            for i, j in u11.frameItems do
                if j.id == a1.initialFrameAssetId then
                    return true
                end
            end

            return false
        end,
        v6
    )
    v6 = {
        savedCloseupConfig = v2,
        savedFrameAssetId = v3,
        isSavedConfigLoading = v4,
        showFrames = v5,
        initialFrameAssetId = a1.initialFrameAssetId,
        initialFrameSelectionRequestId = a1.initialFrameSelectionRequestId,
    }
    local isLoading = false

    if a1.initialFrameAssetId ~= nil then
        isLoading = u11.isLoading
    end

    v6.isInitialFrameSelectionLoading = isLoading
    v6.isInitialFrameAvailable = v7
    local u41 = useEditProfileImageDraft(v6)
    local u46 = useEditProfileImageNavigation({mode = a1.mode})
    local u50 = useEditProfileImageEmotes({selectedEmoteId = u41.selectedEmoteId})
    local v8, u55 = React.useState(false)
    local v9 = u13.canEquipFrame or v8
    local shouldShowUpsell = u13.shouldShowUpsell and not v8
    local useCallback = React.useCallback
    local v10 = {u13.refetchAmpAccess}
    local u69 = useCallback(
        function() -- Line: 150; upvalues: u55 (val), u13 (val)
            u55(true)
            u13.refetchAmpAccess()
        end,
        v10
    )
    local useCallback_2 = React.useCallback
    local v11 = {u2, u41.selectedFrameId, u69, a1.mode}
    local v12 = useCallback_2(
        function(a1_2)
            -- Line: 154
            -- upvalues: HttpService (upval), u41 (val), Constants (upval), EditProfileImageAnalytics (upval), a1 (val)
            -- upvalues: openProfileFramesSubscriptionUpsell (upval), u2 (val), u69 (val)
            local v1 = HttpService:GenerateGUID(false)
            local v2 = nil

            if u41.selectedFrameId ~= nil
                and u41.selectedFrameId ~= Constants.ProfileFrameNoneId then
                v2 = tonumber(u41.selectedFrameId)
            end

            EditProfileImageAnalytics.logSubscribe({mode = a1.mode, purchaseFlowUuid = v1, frameAssetId = v2, source = a1_2})
            openProfileFramesSubscriptionUpsell({dispatch = u2, onGranted = u69, purchaseFlowUuid = v1})
        end,
        v11
    )
    local useMemo_2 = React.useMemo
    local v13 = {u41.selectedFrameId, u11.frameItems}
    v10 = useMemo_2(
        function() -- Line: 175; upvalues: u41 (val), Constants (upval), u11 (val)
            if u41.selectedFrameId and u41.selectedFrameId ~= Constants.ProfileFrameNoneId then
                for i, j in u11.frameItems do
                    if j.id == u41.selectedFrameId then
                        return j.previewImage or j.image
                    end
                end

                return nil
            end

            return nil
        end,
        v13
    )
    v11 = useLocalization({
        frames = TextKeys.Frames,
        subscribe = TextKeys.Subscribe,
        save = TextKeys.Save,
    })
    local useMemo_3 = React.useMemo
    local v14 = {u50.ownedEmotes, u50.recommendedEmotes, u11.frameItems, u50.freeLabel}
    v13 = useMemo_3(
        function() -- Line: 193; upvalues: buildEditProfileImageAssetItems (upval), u50 (val), u11 (val)
            return buildEditProfileImageAssetItems({
                ownedEmotes = u50.ownedEmotes,
                recommendedEmotes = u50.recommendedEmotes,
                frameItems = u11.frameItems,
                freeLabel = u50.freeLabel,
            })
        end,
        v14
    )
    local u144 = useEditProfileImageSave({
        mode = a1.mode,
        activeView = u46.activeView,
        titleBackAvailable = u46.titleBackAvailable,
        selectedEmoteId = u41.selectedEmoteId,
        savedEmoteAssetId = v2.emoteAssetId,
        selectedFrameId = u41.selectedFrameId,
        showFrames = v5,
        distanceScale = u41.distanceScale,
        yRotDeg = u41.yRotDeg,
        cutoutFieldOfViewDeg = a1.cutoutFieldOfViewDeg,
        localUserId = v1,
        isPlusSubscriber = if not u13.ampAccess then false else u13.ampAccess.granted,
        dispatch = u2,
        onReturnToCombined = u46.onReturnToCombined,
        onClose = a1.onClose,
        onSaveSuccess = a1.onSaveSuccess,
    })
    local useCallback_3 = React.useCallback
    local v15 = {u41.resetFromSavedConfig, u144.resetTransientState, a1.onClose}
    local u153 = useCallback_3(
        function() -- Line: 228; upvalues: u41 (val), u144 (val), a1 (val)
            u41.resetFromSavedConfig()
            u144.resetTransientState()
            a1.onClose()
        end,
        v15
    )
    local useCallback_4 = React.useCallback
    local v16 = {
        a1.mode,
        u46.isFramesOnlyEntry,
        u46.activeView,
        u46.titleBackAvailable,
        u46.onReturnToCombined,
        u50.isRecommendedEmoteSelected,
        u153,
        u41.clearSelectedEmote,
    }
    local v17 = useCallback_4(
        function()
            -- Line: 235
            -- upvalues: u46 (val), u153 (val), FFlagEditProfileFramesEnabled (upval), u50 (val), u41 (val)
            -- upvalues: EditProfileImageAnalytics (upval), a1 (val)
            local clearSelectedEmote, v1

            if u46.isFramesOnlyEntry then
                v1 = "exit"
                clearSelectedEmote = u153
            elseif u46.activeView ~= "emotes" or FFlagEditProfileFramesEnabled then
                if u46.titleBackAvailable then
                    v1 = "return_to_combined"
                    clearSelectedEmote = u46.onReturnToCombined
                elseif not u50.isRecommendedEmoteSelected then
                    v1 = "exit"
                    clearSelectedEmote = u153
                else
                    v1 = "clear_emote"
                    clearSelectedEmote = u41.clearSelectedEmote
                end
            elseif not u50.isRecommendedEmoteSelected then
                v1 = "exit"
                clearSelectedEmote = u153
            else
                v1 = "clear_emote"
                clearSelectedEmote = u41.clearSelectedEmote
            end

            EditProfileImageAnalytics.logBack({mode = a1.mode, activeView = u46.activeView, outcome = v1})
            clearSelectedEmote()
        end,
        v16
    )
    local useCallback_5 = React.useCallback
    local v18 = {a1.mode, u50.onRetry}
    v15 = useCallback_5(
        function() -- Line: 280; upvalues: EditProfileImageAnalytics (upval), a1 (val), u50 (val)
            EditProfileImageAnalytics.logRetry({assetType = "emotes", mode = a1.mode})
            u50.onRetry()
        end,
        v18
    )
    local useCallback_6 = React.useCallback
    local v19 = {a1.mode, u11.refetch}
    v16 = useCallback_6(
        function() -- Line: 288; upvalues: EditProfileImageAnalytics (upval), a1 (val), u11 (val)
            EditProfileImageAnalytics.logRetry({assetType = "frames", mode = a1.mode})
            u11.refetch()
        end,
        v19
    )
    v18 = FFlagEditProfileFramesEnabled

    if v18 then
        v18 = v5

        if v18 then
            v18 = not v9

            if v18 then
                v18 = false

                if u41.selectedFrameId ~= nil then
                    v18 = u41.selectedFrameId ~= Constants.ProfileFrameNoneId
                end
            end
        end
    end

    v19 = editProfileImageHelpers.resolveFooterCta({
        isFramesOnlyEntry = u46.isFramesOnlyEntry,
        isRecommendedEmoteSelected = u50.isRecommendedEmoteSelected,
        isEquipRestrictedFrameSelected = v18,
    })
    local v20 = React.useRef(nil)

    useFocusOnMountEffect(v20, 0)

    return {
        navigation = {
            activeView = u46.activeView,
            closeButtonRef = v20,
            onExpandEmotes = u46.onExpandEmotes,
            onExpandFrames = u46.onExpandFrames,
            onTitleBack = u46.onTitleBack,
            onBack = v17,
            onLeaveScreen = u153,
            onDidFocus = u144.resetTransientState,
        },
        emotes = {
            selectedEmoteId = u41.selectedEmoteId,
            ownedItems = v13.ownedEmoteItems,
            recommendedItems = v13.recommendedEmoteItems,
            items = v13.combinedEmoteItems,
            isLoading = u50.isLoading,
            hasError = u50.hasError,
            hasMore = u50.hasMoreEmotes,
            isLoadingMore = u50.isLoadingMoreEmotes,
            hasLoadMoreError = u50.hasLoadMoreError,
            onSelect = u41.onSelectEmote,
            onRetry = v15,
            onMore = u50.onMoreEmotes,
        },
        frames = {
            show = v5,
            shouldShowUpsell = shouldShowUpsell,
            selectedFrameId = u41.selectedFrameId,
            items = v13.frameAssetItems,
            isLoading = u11.isLoading,
            hasError = u11.hasError,
            selectedImage = v10,
            localizedTitle = v11.frames,
            onSelect = u41.onSelectFrame,
            onRetry = v16,
            onOpenSubscriptionUpsell = v12,
        },
        preview = {
            localUserId = v1,
            yRotDeg = u41.yRotDeg,
            distanceScale = u41.distanceScale,
            onYRotDegChanged = u41.onYRotDegChanged,
            onDistanceScaleChanged = u41.onDistanceScaleChanged,
        },
        footer = {
            isSaving = u144.isSaving,
            cta = v19,
            subscribeLabel = v11.subscribe,
            saveLabel = v11.save,
            onSave = u144.onSave,
        },
    }
end