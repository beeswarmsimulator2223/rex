-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.UndoRedoBar.useUndoRedoBarViewModel
-- Decompile time: 9.49 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local AvatarExperienceSave = require(Parent.AvatarExperienceSave)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local SignalsReact = require(Parent.SignalsReact)
local Navigation = require(Parent.Navigation)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local Foundation = require(Parent.Foundation)
local ToastRodux = require(Parent.ToastRodux)
local tutils = require(Parent.tutils)
local IconName = Foundation.Enums.IconName
local FFlagAXExtendUndoRedoTracking = AvatarExperienceFlags.FFlagAXExtendUndoRedoTracking
local FFlagAXMigrateBuilderIcons = AvatarExperienceFlags.FFlagAXMigrateBuilderIcons
local FFlagAXResetAvatarButton = AvatarExperienceFlags.FFlagAXResetAvatarButton
local SlotBasedEditorAnalytics = AvatarExperienceAnalytics.Surfaces.SlotBasedEditorAnalytics
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local ToastType = ToastRodux.Enums.ToastType
local useSelectorSignal = AvatarExperienceCommon.Hooks.useSelectorSignal
local useTokens = Foundation.Hooks.useTokens
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useAvatarSaveContext = AvatarExperienceSave.Context.useAvatarSaveContext
local useNavigation = Navigation.useNavigation
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local CharacterHistoryStateChangeButtonActivated = AvatarExperienceCommon.State.Actions.CharacterHistoryStateChangeButtonActivated
local ClearScreens = AvatarExperienceNavigation.Actions.ClearScreens
local MenuItemEnum = require(AvatarExperienceControlBar.Enums.MenuItemEnum)
local selectCharacterData = if not FFlagAXResetAvatarButton then
    nil
else
    AvatarExperienceSave.Selectors.selectCharacterData
local ClearTryOns = require(Parent.AvatarExperienceRodux).Actions.ClearTryOns

require(AvatarExperienceControlBar.ControlBarTypes)

local Constants = require(AvatarExperienceControlBar.Constants)
local u97 = if not FFlagAXResetAvatarButton then
    nil
else
    {
        toastMessage = "Feature.Avatar.Message.OutfitCleared",
        isLocalized = false,
        toastType = ToastType.SuccessConfirmation,
    }

return function()
    -- Line: 58
    -- upvalues: useNavigation (val), useDispatch (val), FFlagAXMigrateBuilderIcons (val), useTokens (val)
    -- upvalues: useAvatarSaveContext (val), FFlagAXResetAvatarButton (val), useSelectorSignal (val)
    -- upvalues: selectCharacterData (val), tutils (val), FFlagAXExtendUndoRedoTracking (val), useAvatarRoute (val)
    -- upvalues: SignalsReact (val), React (val), Constants (val), SlotBasedEditorAnalytics (val)
    -- upvalues: CharacterHistoryStateChangeButtonActivated (val), ClearScreens (val), AvatarScreen (val)
    -- upvalues: ClearTryOns (val), SetCurrentToastMessage (val), u97 (val), MenuItemEnum (val), IconName (val)
    local u108, u68, v1
    local u1 = useNavigation()
    local u3 = useDispatch()
    local u7 = if not FFlagAXMigrateBuilderIcons then nil else useTokens()
    local u9 = useAvatarSaveContext()
    local getHistorySignal = u9.getHistorySignal
    local getCurrentHistoryIndexSignal = u9.getCurrentHistoryIndexSignal
    local u18 = if not FFlagAXResetAvatarButton then
        nil
    else
        useSelectorSignal(selectCharacterData, tutils.deepEqual)
    local u22 = if not FFlagAXExtendUndoRedoTracking then nil else useAvatarRoute()
    local u28 = SignalsReact.useSignalState(getHistorySignal)
    local u34 = SignalsReact.useSignalState(getCurrentHistoryIndexSignal)
    local u42 = if not FFlagAXResetAvatarButton then nil else SignalsReact.useSignalState(u18)
    local v2 = {u34, u28}
    local u51 = React.useMemo(
        function() -- Line: 83; upvalues: u34 (val), u28 (val)
            if u34 and u28 then
                return u34 == 1
            end

            return true
        end,
        v2
    )
    local v3 = {u34, u28}
    local u58 = React.useMemo(
        function() -- Line: 91; upvalues: u34 (val), u28 (val)
            if u34 and u28 then
                return u34 == #u28
            end

            return true
        end,
        v3
    )

    if not FFlagAXResetAvatarButton then
        u68 = nil
    else
        local v4 = {u42, u28}
        u68 = React.useMemo(
            function() -- Line: 100; upvalues: u42 (val), Constants (upval)
                if u42
                    and u42.tryOn
                    and u42.tryOn.OutfitTryOn
                    and next(u42.tryOn.OutfitTryOn.TryOnItems) ~= nil then
                    return false
                end

                if u42 and u42.equipped and u42.equipped.EquippedAssets then
                    for i in u42.equipped.EquippedAssets do
                        if table.find(Constants.AssetTypeStringsToKeep, i) == nil then
                            return false
                        end
                    end

                    return true
                end

                return true
            end,
            v4
        )
    end

    local v5 = {u3, u9, u34, u1, u22, u28}
    local u98 = React.useCallback(
        function(a1)
            -- Line: 125
            -- upvalues: u9 (val), u34 (val), SlotBasedEditorAnalytics (upval), FFlagAXExtendUndoRedoTracking (upval)
            -- upvalues: u22 (val), u3 (val), CharacterHistoryStateChangeButtonActivated (upval), u1 (val)
            -- upvalues: ClearScreens (upval), AvatarScreen (upval)
            -- types: a1: boolean
            if u9 then
                local v1 = u9.updateHistoryIndexAndGetCharacterData(u34 + (if not a1 then 1 else -1))

                if v1 then
                    SlotBasedEditorAnalytics.trackUndoRedoClick(a1, if not FFlagAXExtendUndoRedoTracking then nil else if not u22 then nil else if not u22.opaque then nil else u22.opaque.name)

                    u3(
                        CharacterHistoryStateChangeButtonActivated({isUndo = a1, equipped = v1.equipped, tryOn = v1.tryOn})
                    )

                    u1.dispatch(
                        ClearScreens({AvatarScreen.LookDetails})
                    )
                end
            end
        end,
        v5
    )

    if not FFlagAXResetAvatarButton then
        u108 = nil
    else
        local v6 = {u3}
        u108 = React.useCallback(
            function()
                -- Line: 152
                -- upvalues: u18 (val), SlotBasedEditorAnalytics (upval), u22 (val), Constants (upval), u3 (val)
                -- upvalues: CharacterHistoryStateChangeButtonActivated (upval), ClearTryOns (upval)
                -- upvalues: SetCurrentToastMessage (upval), u97 (upval)
                local v1 = u18(false)

                if v1 then
                    if SlotBasedEditorAnalytics.trackAvatarRemoveAllClick and u22 and u22.opaque then
                        SlotBasedEditorAnalytics.trackAvatarRemoveAllClick(u22.opaque.name)
                    end

                    local v2 = {}

                    for i, j in Constants.AssetTypeStringsToKeep do
                        v2[j] = v1.equipped.EquippedAssets[j]
                    end

                    v1.equipped.EquippedAssets = v2
                    u3(CharacterHistoryStateChangeButtonActivated(v1))
                    u3(ClearTryOns())
                    u3(SetCurrentToastMessage(u97))
                end
            end,
            v6
        )
    end

    if FFlagAXExtendUndoRedoTracking then
        v1 = {u28, u22}
        React.useEffect(
            function() -- Line: 182; upvalues: SlotBasedEditorAnalytics (upval), u22 (val), u28 (val)
                if SlotBasedEditorAnalytics.trackUndoHistoryCount
                    and u22
                    and u22.opaque
                    and u28
                    and #u28 then
                    SlotBasedEditorAnalytics.trackUndoHistoryCount(u22.opaque.name, #u28)
                end
            end,
            v1
        )
    end

    v1 = if not FFlagAXResetAvatarButton then {u51, u58, u98} else {u51, u58, u68, u98, u108}

    return {
        items = React.useMemo(
            function()
                -- Line: 197
                -- upvalues: FFlagAXResetAvatarButton (upval), MenuItemEnum (upval), IconName (upval), u7 (val)
                -- upvalues: u108 (val), u68 (val), FFlagAXMigrateBuilderIcons (upval), u98 (val), u51 (val), u58 (val)
                if not FFlagAXResetAvatarButton then
                    return {
                        {
                            type = "icon",
                            isActive = false,
                            id = MenuItemEnum.Undo,
                            icon = if not FFlagAXMigrateBuilderIcons then
                                "icons/actions/edit/undo"
                            else
                                IconName.ArrowCurlToLeft,
                            onActivated = function() -- Line: 244; upvalues: u98 (upval)
                                u98(true)
                            end,
                            disabled = u51,
                        },
                        {
                            type = "icon",
                            isActive = false,
                            id = MenuItemEnum.Redo,
                            icon = if not FFlagAXMigrateBuilderIcons then
                                "icons/actions/edit/redo"
                            else
                                IconName.ArrowCurlToRight,
                            onActivated = function() -- Line: 256; upvalues: u98 (upval)
                                u98(false)
                            end,
                            disabled = u58,
                        },
                    }
                end

                return {
                    {
                        type = "icon",
                        isActive = false,
                        id = MenuItemEnum.Reset.Reset,
                        icon = IconName.ArrowSpinClockwise,
                        iconSize = u7.Size.Size_500,
                        onActivated = function() -- Line: 206; upvalues: u108 (upval)
                            u108()
                        end,
                        disabled = u68,
                    },
                    {
                        type = "icon",
                        isActive = false,
                        id = MenuItemEnum.Undo,
                        icon = if not FFlagAXMigrateBuilderIcons then
                            "icons/actions/edit/undo"
                        else
                            IconName.ArrowCurlToLeft,
                        onActivated = function() -- Line: 217; upvalues: u98 (upval)
                            u98(true)
                        end,
                        disabled = u51,
                    },
                    {
                        type = "icon",
                        isActive = false,
                        id = MenuItemEnum.Redo,
                        icon = if not FFlagAXMigrateBuilderIcons then
                            "icons/actions/edit/redo"
                        else
                            IconName.ArrowCurlToRight,
                        onActivated = function() -- Line: 229; upvalues: u98 (upval)
                            u98(false)
                        end,
                        disabled = u58,
                    },
                }
            end,
            v1
        ),
    }
end