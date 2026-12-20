-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Hooks.useSlotCustomizeFtux
-- Decompile time: 5.92 ms

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSlotBasedEditorContext = require(AvatarExperienceSlotBasedEditor.Context.useSlotBasedEditorContext)
local ScreenLayout = require(AvatarExperienceSlotBasedEditor.Enums.ScreenLayout)
local Navigation = require(Parent.Navigation)
local AXCommon = require(Parent.AXCommon)
local SlotBasedEditorAnalytics = require(Parent.AvatarExperienceAnalytics).Surfaces.SlotBasedEditorAnalytics
local SafeAppStorageService = AXCommon.Lib.SafeAppStorageService
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local useNavigation = Navigation.useNavigation
local selectIsFullView = AXCommon.State.Selectors.selectIsFullView
local useIsSpatial = (require(Parent.Responsive)).useIsSpatial
local MenuItemEnum = require(Parent.AXControlBar).Enums.MenuItemEnum
local u62 = game:DefineFastFlag("AXSlotBasedEditorCustomizeFtuxUseMemStorage2", false)
local u69 = game:DefineFastInt("AXSlotBasedEditorCustomizeFtuxDelay2", 3000) / 1000
local u76 = game:DefineFastInt("AXSlotBasedEditorAvatarSwitcherFtuxDelay2", 1000) / 1000

local function u78(a1) -- Line: 42
    return a1.ScreenSize
end

return function(a1)
    -- Line: 48
    -- upvalues: useNavigation (val), useAvatarRoute (val), useSlotBasedEditorContext (val), useSelector (val)
    -- upvalues: u78 (val), useIsSpatial (val), React (val), selectIsFullView (val), SafeAppStorageService (val)
    -- upvalues: u62 (val), AvatarScreen (val), ScreenLayout (val), u69 (val), SlotBasedEditorAnalytics (val), u76 (val)
    -- upvalues: MenuItemEnum (val)
    -- types: a1: function
    local u2 = useNavigation()
    local u4 = useAvatarRoute()
    local v1 = useSlotBasedEditorContext()
    local screenLayout = v1

    if screenLayout then
        screenLayout = v1.screenLayout
    end

    local u11 = useSelector(u78)
    local u14 = not useIsSpatial()
    local v2 = {u4}
    local u21 = React.useMemo(
        function() -- Line: 56; upvalues: u4 (val)
            return u4 and u4.opaque and u4.opaque.name
        end,
        v2
    )
    local v3 = {u21}
    local u30 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 60; upvalues: selectIsFullView (upval), u21 (val)
                return selectIsFullView(a1, u21)
            end,
            v3
        ))
    )
    local v4 = {u30}
    local u37 = React.useMemo(
        function() -- Line: 66; upvalues: a1 (val), u30 (val)
            return a1(u30)
        end,
        v4
    )
    local u42 = React.useCallback(
        function() -- Line: 70; upvalues: SafeAppStorageService (upval), u62 (upval)
            return (SafeAppStorageService.getItem("AXSlotBasedEditorCustomizeFtux", u62))
        end,
        {}
    )
    local u47 = React.useCallback(
        function(a1) -- Line: 76; upvalues: SafeAppStorageService (upval), u62 (upval)
            SafeAppStorageService.setItem("AXSlotBasedEditorCustomizeFtux", a1, u62)
            SafeAppStorageService.flush()
        end,
        {}
    )
    local v5 = {u42, u47, u21, u37, screenLayout}

    React.useEffect(
        function()
            -- Line: 81
            -- upvalues: u42 (val), u21 (val), AvatarScreen (upval), u14 (val), u37 (val), screenLayout (val)
            -- upvalues: ScreenLayout (upval), u69 (upval), u2 (val), u11 (val), u47 (val)
            -- upvalues: SlotBasedEditorAnalytics (upval), u76 (upval)
            local v1 = u42()
            local u29 = nil

            if v1 ~= "" or u21 ~= AvatarScreen.AvatarEditor or not u14 or not u37 then
                if v1 == "AVATAR_FOCUS_ICON"
                    and u21 == AvatarScreen.AvatarSwitcher
                    and u14
                    and u37 then
                    u29 = task.delay(
                        u76,
                        function()
                            -- Line: 122
                            -- upvalues: u47 (upval), u2 (upval), AvatarScreen (upval), u11 (upval)
                            -- upvalues: SlotBasedEditorAnalytics (upval)
                            u47("PROFILE_REDIRECT")

                            u2.navigate(
                                AvatarScreen.SlotsAvatarSwitcherFtuxPrompt,
                                {
                                    screenSize = u11,
                                    onConfirm = function() -- Line: 126; upvalues: u47 (upval), SlotBasedEditorAnalytics (upval)
                                        u47("FINISHED")
                                        SlotBasedEditorAnalytics.trackSlotsAvatarSwitcherFtuxPrompt()
                                    end,
                                }
                            )
                        end
                    )
                end
            elseif screenLayout == ScreenLayout.LandscapeSplit
                or screenLayout == ScreenLayout.PortraitSlots then
                u29 = task.delay(
                    u69,
                    function()
                        -- Line: 99
                        -- upvalues: u2 (upval), AvatarScreen (upval), u11 (upval), u47 (upval)
                        -- upvalues: SlotBasedEditorAnalytics (upval)
                        u2.navigate(
                            AvatarScreen.SlotsCustomizeFtuxPrompt,
                            {
                                screenSize = u11,
                                onConfirm = function() -- Line: 102; upvalues: u47 (upval), SlotBasedEditorAnalytics (upval)
                                    u47("AVATAR_FOCUS_ICON")
                                    SlotBasedEditorAnalytics.trackSlotsCustomizeFtuxPrompt()
                                end,
                            }
                        )
                    end
                )
            elseif v1 == "AVATAR_FOCUS_ICON" and u21 == AvatarScreen.AvatarSwitcher and u14 and u37 then
                u29 = task.delay(
                    u76,
                    function()
                        -- Line: 122
                        -- upvalues: u47 (upval), u2 (upval), AvatarScreen (upval), u11 (upval)
                        -- upvalues: SlotBasedEditorAnalytics (upval)
                        u47("PROFILE_REDIRECT")

                        u2.navigate(
                            AvatarScreen.SlotsAvatarSwitcherFtuxPrompt,
                            {
                                screenSize = u11,
                                onConfirm = function() -- Line: 126; upvalues: u47 (upval), SlotBasedEditorAnalytics (upval)
                                    u47("FINISHED")
                                    SlotBasedEditorAnalytics.trackSlotsAvatarSwitcherFtuxPrompt()
                                end,
                            }
                        )
                    end
                )
            end

            return function() -- Line: 134; upvalues: u29 (ref)
                if u29 then
                    task.cancel(u29)
                end
            end
        end,
        v5
    )

    local v6 = {}
    local v7 = false

    if u42() == "AVATAR_FOCUS_ICON" then
        v7 = u21 == AvatarScreen.AvatarEditor
    end

    v6.enabled = v7
    v6.menuItemId = MenuItemEnum.Main.AvatarSwitcher

    return v6
end