-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.useAdvancedCustomizationControlBarProps
-- Decompile time: 6.71 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local selectColorAdjustmentButtonColor = AvatarExperienceCommon.State.Selectors.selectColorAdjustmentButtonColor
local selectHasDynamicHead = AvatarExperienceCommon.State.Selectors.selectHasDynamicHead
local SlotBasedEditorAnalytics = AvatarExperienceAnalytics.Surfaces.SlotBasedEditorAnalytics
local useTokens = Foundation.Hooks.useTokens
local useNavigation = Navigation.useNavigation
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local MenuItemEnum = require(AvatarExperienceControlBar.Enums.MenuItemEnum)

require(AvatarExperienceControlBar.ControlBarTypes)

local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXMigrateBuilderIcons = AvatarExperienceFlags.FFlagAXMigrateBuilderIcons
local FFlagAXHideHeadAdjustmentForDefaultHead = AvatarExperienceFlags.FFlagAXHideHeadAdjustmentForDefaultHead

return function(a1)
    -- Line: 37
    -- upvalues: useTokens (val), useNavigation (val), useAvatarRoute (val), useSelector (val)
    -- upvalues: selectColorAdjustmentButtonColor (val), React (val), AvatarScreen (val), SlotBasedEditorAnalytics (val)
    -- upvalues: MenuItemEnum (val), FFlagAXHideHeadAdjustmentForDefaultHead (val), selectHasDynamicHead (val)
    -- upvalues: FFlagAXMigrateBuilderIcons (val), IconName (val), IconVariant (val)
    local v1 = useTokens()
    local u4 = useNavigation()
    local u6 = useAvatarRoute()
    local u9 = useSelector(selectColorAdjustmentButtonColor)
    local Size_600 = v1.Size.Size_600
    local avatarRoute = a1.avatarRoute

    if avatarRoute then
        avatarRoute = a1.avatarRoute.opaque

        if avatarRoute then
            avatarRoute = a1.avatarRoute.opaque.name
        end
    end

    local v2 = {u4, u6}
    local u26 = React.useCallback(
        function()
            -- Line: 48
            -- upvalues: u4 (val), AvatarScreen (upval), u6 (val), SlotBasedEditorAnalytics (upval)
            -- upvalues: MenuItemEnum (upval)
            u4.navigate(AvatarScreen.AccessoryAdjustment)

            if u6 and u6.opaque then
                SlotBasedEditorAnalytics.trackAdvancedCustomizationControlBarClickFromSurface(MenuItemEnum.AvatarRefinement.AdjustAccessory, u6.opaque.name)
            end
        end,
        v2
    )
    local v3 = {u4, u6}
    local u33 = React.useCallback(
        function()
            -- Line: 58
            -- upvalues: u4 (val), AvatarScreen (upval), u6 (val), SlotBasedEditorAnalytics (upval)
            -- upvalues: MenuItemEnum (upval)
            u4.navigate(AvatarScreen.BodyShape)

            if u6 and u6.opaque then
                SlotBasedEditorAnalytics.trackAdvancedCustomizationControlBarClickFromSurface(MenuItemEnum.AvatarRefinement.BodyScale, u6.opaque.name)
            end
        end,
        v3
    )
    local v4 = {u4, u6}
    local u40 = React.useCallback(
        function()
            -- Line: 68
            -- upvalues: u4 (val), AvatarScreen (upval), u6 (val), SlotBasedEditorAnalytics (upval)
            -- upvalues: MenuItemEnum (upval)
            u4.navigate(AvatarScreen.HeadRefinement)

            if u6 and u6.opaque then
                SlotBasedEditorAnalytics.trackAdvancedCustomizationControlBarClickFromSurface(MenuItemEnum.AvatarRefinement.CustomizeHead, u6.opaque.name)
            end
        end,
        v4
    )
    local v5 = {u4, u6}
    local u47 = React.useCallback(
        function()
            -- Line: 78
            -- upvalues: u6 (val), AvatarScreen (upval), u4 (val), SlotBasedEditorAnalytics (upval)
            -- upvalues: MenuItemEnum (upval)
            if u6 and u6.current and u6.current.name == AvatarScreen.LayeredMakeupSort then
                u4.pop()
            end

            u4.navigate(AvatarScreen.LayeredClothingSort)

            if u6 and u6.opaque then
                SlotBasedEditorAnalytics.trackAdvancedCustomizationControlBarClickFromSurface(MenuItemEnum.AvatarRefinement.ClothingLayers, u6.opaque.name)
            end
        end,
        v5
    )
    local v6 = {u4, u6}
    local u54 = React.useCallback(
        function()
            -- Line: 93
            -- upvalues: u6 (val), AvatarScreen (upval), u4 (val), SlotBasedEditorAnalytics (upval)
            -- upvalues: MenuItemEnum (upval)
            if u6 and u6.current and u6.current.name == AvatarScreen.LayeredClothingSort then
                u4.pop()
            end

            u4.navigate(AvatarScreen.LayeredMakeupSort)

            if u6 and u6.opaque then
                SlotBasedEditorAnalytics.trackAdvancedCustomizationControlBarClickFromSurface(MenuItemEnum.AvatarRefinement.MakeupLayers, u6.opaque.name)
            end
        end,
        v6
    )
    local v7 = {u4, u6}
    local u61 = React.useCallback(
        function()
            -- Line: 108
            -- upvalues: u4 (val), AvatarScreen (upval), u6 (val), SlotBasedEditorAnalytics (upval)
            -- upvalues: MenuItemEnum (upval)
            u4.navigate(AvatarScreen.ColorAdjustment)

            if u6 and u6.opaque then
                SlotBasedEditorAnalytics.trackAdvancedCustomizationControlBarClickFromSurface(MenuItemEnum.AvatarRefinement.ColorAdjustment, u6.opaque.name)
            end
        end,
        v7
    )
    local u66 = if not FFlagAXHideHeadAdjustmentForDefaultHead then
        nil
    else
        useSelector(selectHasDynamicHead)
    local v8 = {
        avatarRoute,
        u26,
        u33,
        u40,
        u47,
        u54,
        u61,
        u9,
        if not FFlagAXHideHeadAdjustmentForDefaultHead then nil else u66,
    }

    return {
        config = React.useMemo(
            function()
                -- Line: 121
                -- upvalues: MenuItemEnum (upval), FFlagAXMigrateBuilderIcons (upval), IconName (upval)
                -- upvalues: IconVariant (upval), u26 (val), avatarRoute (val), AvatarScreen (upval), Size_600 (val)
                -- upvalues: u33 (val), u40 (val), FFlagAXHideHeadAdjustmentForDefaultHead (upval), u66 (val), u47 (val)
                -- upvalues: u54 (val), u9 (val), u61 (val)
                local v1
                local v2 = {}
                local v3 = {type = "icon", id = MenuItemEnum.AvatarRefinement.AdjustAccessory}
                v3.icon = if not FFlagAXMigrateBuilderIcons then
                    "icons/menu/clothing/hats_off"
                else
                    IconName.HatFedora
                v3.activeIcon = if not FFlagAXMigrateBuilderIcons then
                    "icons/menu/clothing/hats_on"
                else
                    IconName.HatFedora
                v3.activeIconVariant = if not FFlagAXMigrateBuilderIcons then nil else IconVariant.Filled
                v3.onActivated = u26
                v3.isActive = avatarRoute == AvatarScreen.AccessoryAdjustment
                v3.iconSize = Size_600
                local v4 = {type = "icon", id = MenuItemEnum.AvatarRefinement.BodyScale}
                v4.icon = if not FFlagAXMigrateBuilderIcons then
                    "icons/menu/clothing/build_off"
                else
                    IconName.PersonStandingDualArrowsVertical
                v4.activeIcon = if not FFlagAXMigrateBuilderIcons then
                    "icons/menu/clothing/build_on"
                else
                    IconName.PersonStandingDualArrowsVertical
                v4.activeIconVariant = if not FFlagAXMigrateBuilderIcons then nil else IconVariant.Filled
                v4.onActivated = u33
                v4.isActive = avatarRoute == AvatarScreen.BodyShape
                v4.iconSize = Size_600
                local v5 = {type = "icon", id = MenuItemEnum.AvatarRefinement.CustomizeHead}
                v5.icon = if not FFlagAXMigrateBuilderIcons then
                    "icons/menu/clothing/classicHead_off"
                else
                    IconName.HeadBlank
                v5.activeIcon = if not FFlagAXMigrateBuilderIcons then
                    "icons/menu/clothing/classicHead_on"
                else
                    IconName.HeadBlank
                v5.activeIconVariant = if not FFlagAXMigrateBuilderIcons then nil else IconVariant.Filled
                v5.onActivated = u40
                v5.isActive = avatarRoute == AvatarScreen.HeadRefinement
                v5.iconSize = Size_600
                v5.visible = if not FFlagAXHideHeadAdjustmentForDefaultHead then nil else u66
                local v6 = {type = "icon", id = MenuItemEnum.AvatarRefinement.ClothingLayers}
                v6.icon = if not FFlagAXMigrateBuilderIcons then
                    "icons/menu/clothing/clothing_off"
                else
                    IconName.ClothesHanger
                v6.activeIcon = if not FFlagAXMigrateBuilderIcons then
                    "icons/menu/clothing/clothing_on"
                else
                    IconName.ClothesHanger
                v6.activeIconVariant = if not FFlagAXMigrateBuilderIcons then nil else IconVariant.Filled
                v6.onActivated = u47
                v6.isActive = avatarRoute == AvatarScreen.LayeredClothingSort
                v6.iconSize = Size_600
                local v7 = {type = "icon", id = MenuItemEnum.AvatarRefinement.MakeupLayers}
                v7.icon = if not FFlagAXMigrateBuilderIcons then
                    "icons/menu/clothing/eyelash_on"
                else
                    IconName.LipsLipstickMakeupBrush
                v7.activeIcon = if not FFlagAXMigrateBuilderIcons then
                    "icons/menu/clothing/eyelash_off"
                else
                    IconName.LipsLipstickMakeupBrush
                v7.activeIconVariant = if not FFlagAXMigrateBuilderIcons then nil else IconVariant.Filled
                v7.onActivated = u54
                v7.isActive = avatarRoute == AvatarScreen.LayeredMakeupSort
                v7.iconSize = Size_600

                if not u9 then
                    v1 = nil
                else
                    v1 = {
                        type = "color",
                        Selectable = true,
                        id = MenuItemEnum.AvatarRefinement.ColorAdjustment,
                        colorSize = Size_600,
                    }
                    v1.colors = {u9}
                    v1.onActivated = u61
                    v1.isActive = avatarRoute == AvatarScreen.ColorAdjustment
                end

                v2[1] = v3
                v2[2] = v4
                v2[3] = v5
                v2[4] = v6
                v2[5] = v7
                v2[6] = v1

                return v2
            end,
            v8
        ),
    }
end