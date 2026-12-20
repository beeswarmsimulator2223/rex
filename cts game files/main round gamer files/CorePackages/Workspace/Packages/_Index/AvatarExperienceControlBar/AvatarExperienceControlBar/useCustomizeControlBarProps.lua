-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.useCustomizeControlBarProps
-- Decompile time: 16.70 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local UserLib = require(Parent.UserLib)
local Navigation = require(Parent.Navigation)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local Localization = require(Parent.Localization)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local Foundation = require(Parent.Foundation)
local selectColorAdjustmentButtonColor = AvatarExperienceCommon.State.Selectors.selectColorAdjustmentButtonColor
local selectHasDynamicHead = AvatarExperienceCommon.State.Selectors.selectHasDynamicHead
local SlotBasedEditorAnalytics = AvatarExperienceAnalytics.Surfaces.SlotBasedEditorAnalytics
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useNavigation = Navigation.useNavigation
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local useSemanticTokens = require(AvatarExperienceControlBar.Hooks.useSemanticTokens)
local useLocalization = Localization.Hooks.useLocalization
local useUndoRedoBarViewModel = require(script.Parent.UndoRedoBar.useUndoRedoBarViewModel)
local IconName = Foundation.Enums.IconName
local PopoverAlign = Foundation.Enums.PopoverAlign
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = UserLib.Utils.Constants
local MenuItemEnum = require(AvatarExperienceControlBar.Enums.MenuItemEnum)

require(AvatarExperienceControlBar.ControlBarTypes)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXAvatarSharingEntryPoint = AvatarExperienceFlags.FFlagAXAvatarSharingEntryPoint
local FFlagAXMigrateBuilderIcons = AvatarExperienceFlags.FFlagAXMigrateBuilderIcons
local FFlagAXResetAvatarButton = require(Parent.AvatarExperienceFlags).FFlagAXResetAvatarButton
local FFlagAXHideHeadAdjustmentForDefaultHead = require(Parent.AvatarExperienceFlags).FFlagAXHideHeadAdjustmentForDefaultHead
local FFlagAXFavoritesManagerNavEntry = require(Parent.AvatarExperienceFlags).FFlagAXFavoritesManagerNavEntry
local FFlagAXUseProfileIconEntryPoint = AvatarExperienceFlags.FFlagAXUseProfileIconEntryPoint
local FFlagMeProfileEntryTooltipEnabled = AvatarExperienceFlags.FFlagMeProfileEntryTooltipEnabled
local FFlagMeProfileEntryTooltipVerticalCenter = AvatarExperienceFlags.FFlagMeProfileEntryTooltipVerticalCenter
local useMeProfileEntryTooltip = require(AvatarExperienceControlBar.Hooks.useMeProfileEntryTooltip)
local FFlagControlBarUseProfileFrameThumbnail = AvatarExperienceFlags.FFlagControlBarUseProfileFrameThumbnail
local FFlagAXPPEReturnToEntrySurface = require(Parent.SharedFlags).FFlagAXPPEReturnToEntrySurface
local FFlagEditProfileImageV2Enabled = (require(Parent.SharedFlags)).FFlagEditProfileImageV2Enabled
local AvatarHeadShot = Constants.RbxthumbTypes.AvatarHeadShot
local u112 = {
    [AvatarScreen.Catalog] = true,
    [AvatarScreen.AvatarEditor] = true,
    [AvatarScreen.MySharedAvatars] = true,
    [AvatarScreen.CatalogSearch] = true,
    [AvatarScreen.CatalogSearchLanding] = true,
    [AvatarScreen.SearchLandingFocusedWidgetPage] = true,
}

local function selectUserId(a1) -- Line: 64
    return a1.LocalUserId
end

return function(a1)
    -- Line: 83
    -- upvalues: useSemanticTokens (val), useNavigation (val), FFlagAXUseProfileIconEntryPoint (val)
    -- upvalues: FFlagAXPPEReturnToEntrySurface (val), useAvatarRoute (val), AvatarScreen (val), useSelector (val)
    -- upvalues: selectColorAdjustmentButtonColor (val), selectUserId (val), FFlagMeProfileEntryTooltipEnabled (val)
    -- upvalues: useMeProfileEntryTooltip (val), u112 (val), useLocalization (val), FFlagAXAvatarSharingEntryPoint (val)
    -- upvalues: React (val), SlotBasedEditorAnalytics (val), MenuItemEnum (val), FFlagEditProfileImageV2Enabled (val)
    -- upvalues: FFlagAXFavoritesManagerNavEntry (val), FFlagAXHideHeadAdjustmentForDefaultHead (val)
    -- upvalues: selectHasDynamicHead (val), FFlagAXResetAvatarButton (val), useUndoRedoBarViewModel (val)
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), AvatarHeadShot (val)
    -- upvalues: FFlagControlBarUseProfileFrameThumbnail (val), FFlagMeProfileEntryTooltipVerticalCenter (val)
    -- upvalues: PopoverAlign (val), FFlagAXMigrateBuilderIcons (val), IconName (val)
    local u2 = useSemanticTokens()
    local u4 = useNavigation()
    local u10 = nil

    if FFlagAXUseProfileIconEntryPoint or FFlagAXPPEReturnToEntrySurface then
        u10 = useAvatarRoute()
    end

    local u19 = FFlagAXUseProfileIconEntryPoint

    if u19 then
        u19 = false

        if u10 ~= nil then
            u19 = u10.opaque.name == AvatarScreen.Profile
        end
    end

    local u22 = useSelector(selectColorAdjustmentButtonColor)
    local u25 = useSelector(selectUserId)
    local u58 = nil

    if FFlagMeProfileEntryTooltipEnabled then
        local isVisible = false

        if u10 ~= nil then
            isVisible = u10.isVisible

            if isVisible then
                isVisible = not u10.isOverlayVisible

                if isVisible then
                    isVisible = false

                    if u10.current.key == u4.state.key then
                        isVisible = u112[u10.current.name] == true
                    end
                end
            end
        end

        u58 = useMeProfileEntryTooltip(isVisible, if not u10 then nil else u10.current.key)
    end

    local u79 = useLocalization({
        adjustAccessory = "Feature.Avatar.Label.Title.AccessoryAdjustment",
        bodyShape = "Feature.Avatar.Label.Title.BodyShape",
        clothingLayering = "Feature.Avatar.Label.Title.ClothingLayering",
        makeupLayering = "Feature.Avatar.Label.Title.MakeupLayering",
        headAdjustment = "Feature.Avatar.Label.Title.HeadAdjustment",
        profilePhoto = "Feature.Avatar.Label.Title.ProfilePhoto",
        skinColor = "Feature.Avatar.ColorAdjustmentPage.Title",
        profileTooltip = if not FFlagMeProfileEntryTooltipEnabled then nil else "Feature.Avatar.profile.tooltip",
        shareAvatar = if not FFlagAXAvatarSharingEntryPoint then nil else "Feature.Avatar.Action.ShareAvatar",
        myPublishedAvatars = if not FFlagAXAvatarSharingEntryPoint then nil else "Feature.Avatar.Action.MyPublishedAvatars",
    })
    local v1 = {u4}
    local u91 = React.useCallback(
        function()
            -- Line: 120
            -- upvalues: u4 (val), AvatarScreen (upval), SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
            u4.navigate(AvatarScreen.AccessoryAdjustment)
            SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.AvatarRefinement.AdjustAccessory)
        end,
        v1
    )
    local v2 = {u4}
    local u97 = React.useCallback(
        function()
            -- Line: 125
            -- upvalues: u4 (val), AvatarScreen (upval), SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
            u4.navigate(AvatarScreen.BodyShape)
            SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.AvatarRefinement.BodyScale)
        end,
        v2
    )
    local v3 = {u4}
    local u103 = React.useCallback(
        function()
            -- Line: 130
            -- upvalues: u4 (val), AvatarScreen (upval), SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
            u4.navigate(AvatarScreen.HeadRefinement)
            SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.AvatarRefinement.CustomizeHead)
        end,
        v3
    )
    local v4 = {u4}
    local u109 = React.useCallback(
        function()
            -- Line: 135
            -- upvalues: u4 (val), AvatarScreen (upval), SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
            u4.navigate(AvatarScreen.LayeredClothingSort)
            SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.AvatarRefinement.ClothingLayers)
        end,
        v4
    )
    local v5 = {u4}
    local u115 = React.useCallback(
        function()
            -- Line: 140
            -- upvalues: u4 (val), AvatarScreen (upval), SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
            u4.navigate(AvatarScreen.LayeredMakeupSort)
            SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.AvatarRefinement.MakeupLayers)
        end,
        v5
    )
    local v6 = {u4}
    local u121 = React.useCallback(
        function()
            -- Line: 145
            -- upvalues: u4 (val), AvatarScreen (upval), SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
            u4.navigate(AvatarScreen.ColorAdjustment)
            SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.AvatarRefinement.ColorAdjustment)
        end,
        v6
    )
    local u131 = nil
    local u138 = nil

    if FFlagAXAvatarSharingEntryPoint then
        local v7 = {u4}
        u131 = React.useCallback(
            function()
                -- Line: 152
                -- upvalues: u4 (val), AvatarScreen (upval), SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
                local key = if not u4.state then
                    nil
                else
                    if not u4.state.key then nil else u4.state.key
                u4.navigate(
                    AvatarScreen.LookComposerPage,
                    {prevNavPage = key}
                )

                SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.SharedCommunityAvatars.ShareAvatar)
            end,
            v7
        )
        v7 = {u4}
        u138 = React.useCallback(
            function()
                -- Line: 160
                -- upvalues: u4 (val), AvatarScreen (upval), SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
                u4.navigate(AvatarScreen.MySharedAvatars)
                SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.SharedCommunityAvatars.MyPublishedAvatars)
            end,
            v7
        )
    end

    local u186 = React.useCallback(
        function()
            -- Line: 166
            -- upvalues: u4 (val), FFlagEditProfileImageV2Enabled (upval), u10 (ref)
            -- upvalues: FFlagAXUseProfileIconEntryPoint (upval), u112 (upval), AvatarScreen (upval)
            -- upvalues: FFlagMeProfileEntryTooltipEnabled (upval), u58 (ref), FFlagAXPPEReturnToEntrySurface (upval)
            -- upvalues: SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
            local key = if not u4.state then
                nil
            else
                if not u4.state.key then nil else u4.state.key

            if not FFlagEditProfileImageV2Enabled then
                local v1
                local name_2 = if not u10 then key else u10.opaque.name
                local Profile_2 = if not FFlagAXUseProfileIconEntryPoint then
                    AvatarScreen.ProfilePictureEditorEmotes
                else
                    if not u112[name_2] then
                        AvatarScreen.ProfilePictureEditorEmotes
                    else
                        AvatarScreen.Profile

                if Profile_2 == AvatarScreen.Profile then
                    v1 = {
                        entryOrigin = {
                            screenName = name_2,
                            screenParams = if not u10 then nil else u10.opaque.params,
                        },
                    }
                elseif not FFlagAXPPEReturnToEntrySurface then
                    v1 = {prevNavPage = key}
                else
                    v1 = {
                        entryOrigin = if not u10 then
                            nil
                        else
                            {
                                screenName = u10.opaque.name,
                                screenParams = u10.opaque.params,
                            },
                    }
                end

                u4.navigate(Profile_2, v1)

                if FFlagMeProfileEntryTooltipEnabled and u58 and Profile_2 == AvatarScreen.Profile then
                    u58.dismiss()
                end
            else
                local name = if not u10 then key else u10.opaque.name

                if not FFlagAXUseProfileIconEntryPoint then
                    if not FFlagAXPPEReturnToEntrySurface then
                        u4.navigate(
                            AvatarScreen.EditProfileImage,
                            {prevNavPage = key}
                        )
                    else
                        u4.navigate(
                            AvatarScreen.EditProfileImage,
                            {
                                entryOrigin = if not u10 then
                                    nil
                                else
                                    {
                                        screenName = u10.opaque.name,
                                        screenParams = u10.opaque.params,
                                    },
                            }
                        )
                    end
                elseif u112[name] then
                    u4.navigate(
                        AvatarScreen.Profile,
                        {
                            entryOrigin = {
                                screenName = name,
                                screenParams = if not u10 then nil else u10.opaque.params,
                            },
                        }
                    )

                    if FFlagMeProfileEntryTooltipEnabled and u58 then
                        u58.dismiss()
                    end
                elseif not FFlagAXPPEReturnToEntrySurface then
                    u4.navigate(
                        AvatarScreen.EditProfileImage,
                        {prevNavPage = key}
                    )
                else
                    u4.navigate(
                        AvatarScreen.EditProfileImage,
                        {
                            entryOrigin = if not u10 then
                                nil
                            else
                                {
                                    screenName = u10.opaque.name,
                                    screenParams = u10.opaque.params,
                                },
                        }
                    )
                end
            end

            SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.More.ProfilePhoto)
        end,
        {
            u4,
            if FFlagAXUseProfileIconEntryPoint then
                u10
            else
                if not FFlagAXPPEReturnToEntrySurface then nil else u10,
            if not FFlagMeProfileEntryTooltipEnabled then nil else if not u58 then nil else u58.dismiss,
        }
    )
    local u199 = nil

    if FFlagAXFavoritesManagerNavEntry then
        local v8 = {u4}
        u199 = React.useCallback(
            function()
                -- Line: 235
                -- upvalues: u4 (val), AvatarScreen (upval), SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
                u4.navigate(AvatarScreen.FavoritesSaved)
                SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.Main.Favorites)
            end,
            v8
        )
    end

    local u204 = if not FFlagAXHideHeadAdjustmentForDefaultHead then
        nil
    else
        useSelector(selectHasDynamicHead)
    local u208 = if not FFlagAXResetAvatarButton then nil else useUndoRedoBarViewModel()

    return {
        config = React.useMemo(
            function()
                -- Line: 251
                -- upvalues: MenuItemEnum (upval), a1 (val), getRbxthumbWithTypeSizeAndOptions (upval), u25 (val)
                -- upvalues: AvatarHeadShot (upval), FFlagControlBarUseProfileFrameThumbnail (upval), u186 (val)
                -- upvalues: FFlagAXUseProfileIconEntryPoint (upval), u19 (val)
                -- upvalues: FFlagMeProfileEntryTooltipEnabled (upval), u58 (ref)
                -- upvalues: FFlagMeProfileEntryTooltipVerticalCenter (upval), PopoverAlign (upval), u79 (val)
                -- upvalues: FFlagAXMigrateBuilderIcons (upval), IconName (upval), SlotBasedEditorAnalytics (upval)
                -- upvalues: u2 (val), u91 (val), u97 (val), u103 (val), FFlagAXHideHeadAdjustmentForDefaultHead (upval)
                -- upvalues: u204 (val), u109 (val), u115 (val), u22 (val), u121 (val)
                -- upvalues: FFlagAXAvatarSharingEntryPoint (upval), u131 (ref), u138 (ref)
                -- upvalues: FFlagAXFavoritesManagerNavEntry (upval), u199 (ref), FFlagAXResetAvatarButton (upval)
                -- upvalues: u208 (val)
                local v1
                local v2 = {}
                local v3 = {
                    type = "image",
                    hideIndicator = true,
                    id = MenuItemEnum.Main.AvatarSwitcher,
                }
                local thumbnailUrl = if not a1.thumbnailUrl then
                    getRbxthumbWithTypeSizeAndOptions(u25, AvatarHeadShot, 150, true, true, FFlagControlBarUseProfileFrameThumbnail)
                else
                    a1.thumbnailUrl
                v3.thumbnailUrl = thumbnailUrl
                v3.onActivated = u186
                v3.visible = if not FFlagAXUseProfileIconEntryPoint then nil else not u19
                v3.toolTipConfig = if not FFlagMeProfileEntryTooltipEnabled or not u58 then
                    nil
                else
                    {
                        compact = true,
                        align = if not FFlagMeProfileEntryTooltipVerticalCenter then nil else PopoverAlign.Center,
                        bodyText = u79.profileTooltip,
                        open = u58.showTooltip,
                        onShown = u58.onShown,
                        onDismiss = u58.dismiss,
                    }
                v3.enableFocusAnimation = if not a1.focusAnimation then
                    nil
                else
                    a1.focusAnimation.enabled
                        and a1.focusAnimation.menuItemId == MenuItemEnum.Main.AvatarSwitcher
                local v4 = {
                    type = "icon",
                    id = MenuItemEnum.Main.AvatarRefinement,
                    icon = if not FFlagAXMigrateBuilderIcons then
                        "icons/menu/customize"
                    else
                        IconName.PersonStandingGear,
                    onActivated = function() -- Line: 288; upvalues: SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
                        SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.Main.AvatarRefinement)
                    end,
                }
                local v5 = {}
                local v6 = {
                    type = "icon",
                    id = MenuItemEnum.AvatarRefinement.AdjustAccessory,
                    text = u79.adjustAccessory,
                    icon = if not FFlagAXMigrateBuilderIcons then
                        "icons/menu/clothing/hats_off"
                    else
                        IconName.HatFedora,
                    iconSize = u2.defaultLegacyIconSize,
                    onActivated = u91,
                }
                local v7 = {
                    type = "icon",
                    id = MenuItemEnum.AvatarRefinement.BodyScale,
                    text = u79.bodyShape,
                    icon = if not FFlagAXMigrateBuilderIcons then
                        "icons/menu/clothing/build_off"
                    else
                        IconName.PersonStandingDualArrowsVertical,
                    iconSize = u2.defaultLegacyIconSize,
                    onActivated = u97,
                }
                local v8 = {
                    type = "icon",
                    id = MenuItemEnum.AvatarRefinement.CustomizeHead,
                    text = u79.headAdjustment,
                    icon = if not FFlagAXMigrateBuilderIcons then
                        "icons/menu/clothing/classicHead_off"
                    else
                        IconName.HeadBlank,
                    iconSize = u2.defaultLegacyIconSize,
                    onActivated = u103,
                    visible = if not FFlagAXHideHeadAdjustmentForDefaultHead then nil else u204,
                }
                local v9 = {
                    type = "icon",
                    id = MenuItemEnum.AvatarRefinement.ClothingLayers,
                    text = u79.clothingLayering,
                    icon = if not FFlagAXMigrateBuilderIcons then
                        "icons/menu/clothing/clothing_off"
                    else
                        IconName.ClothesHanger,
                    iconSize = u2.defaultLegacyIconSize,
                    onActivated = u109,
                }
                local v10 = {
                    type = "icon",
                    id = MenuItemEnum.AvatarRefinement.MakeupLayers,
                    text = u79.makeupLayering,
                    icon = if not FFlagAXMigrateBuilderIcons then
                        "icons/menu/clothing/eyelash_off"
                    else
                        IconName.LipsLipstickMakeupBrush,
                    iconSize = u2.defaultLegacyIconSize,
                    onActivated = u115,
                }

                if not u22 then
                    v1 = nil
                else
                    v1 = {
                        type = "color",
                        id = MenuItemEnum.AvatarRefinement.ColorAdjustment,
                        text = u79.skinColor,
                    }
                    v1.colors = {u22}
                    v1.colorSize = u2.defaultLegacyIconSize
                    v1.onActivated = u121
                end

                v5[1] = v6
                v5[2] = v7
                v5[3] = v8
                v5[4] = v9
                v5[5] = v10
                v5[6] = v1
                v4.children = v5

                if not FFlagAXAvatarSharingEntryPoint then
                    v5 = nil
                else
                    v5 = {type = "icon", id = MenuItemEnum.Main.SharedCommunityAvatars}
                    v5.icon = if not FFlagAXMigrateBuilderIcons then
                        "icons/actions/edit/add"
                    else
                        IconName.CirclePlus

                    function v5.onActivated()
                        -- Line: 360
                        -- upvalues: SlotBasedEditorAnalytics (upval), MenuItemEnum (upval)
                        SlotBasedEditorAnalytics.trackControlBarClick(MenuItemEnum.Main.SharedCommunityAvatars)
                    end

                    v5.children = {
                        {
                            type = "icon",
                            id = MenuItemEnum.SharedCommunityAvatars.ShareAvatar,
                            text = u79.shareAvatar,
                            icon = if not FFlagAXMigrateBuilderIcons then
                                "icons/common/plus_heavy"
                            else
                                IconName.PlusLarge,
                            iconSize = u2.defaultLegacyIconSize,
                            onActivated = u131,
                        },
                        {
                            type = "icon",
                            id = MenuItemEnum.SharedCommunityAvatars.MyPublishedAvatars,
                            text = u79.myPublishedAvatars,
                            icon = if not FFlagAXMigrateBuilderIcons then
                                "icons/actions/friend_sort/my_profile"
                            else
                                IconName.Person,
                            iconSize = u2.defaultLegacyIconSize,
                            onActivated = u138,
                        },
                    }
                end

                v2[1] = v3
                v2[2] = v4
                v2[3] = v5

                if FFlagAXFavoritesManagerNavEntry then
                    table.insert(
                        v2,
                        {
                            type = "icon",
                            isActive = false,
                            id = MenuItemEnum.Main.Favorites,
                            icon = IconName.Star,
                            onActivated = u199,
                        }
                    )
                end

                if FFlagAXResetAvatarButton and a1.showUndoRedo then
                    table.insert(
                        v2,
                        {type = "divider", id = MenuItemEnum.UndoRedoDivider}
                    )

                    for i, j in u208.items do
                        table.insert(v2, j)
                    end
                end

                return v2
            end,
            {
                u25,
                u91,
                u97,
                u103,
                u109,
                u186,
                u121,
                u22,
                a1.thumbnailUrl,
                a1.focusAnimation,
                if not FFlagAXResetAvatarButton then nil else a1.showUndoRedo,
                if not FFlagAXResetAvatarButton then nil else u208,
                if not FFlagAXHideHeadAdjustmentForDefaultHead then nil else u204,
                if not FFlagAXUseProfileIconEntryPoint then nil else u19,
                if not FFlagMeProfileEntryTooltipEnabled then
                    nil
                else
                    if not u58 then nil else u58.showTooltip,
                if not FFlagMeProfileEntryTooltipEnabled then
                    nil
                else
                    if not u10 then nil else u10.opaque.name,
                if not FFlagMeProfileEntryTooltipEnabled then nil else u79.profileTooltip,
            }
        ),
    }
end