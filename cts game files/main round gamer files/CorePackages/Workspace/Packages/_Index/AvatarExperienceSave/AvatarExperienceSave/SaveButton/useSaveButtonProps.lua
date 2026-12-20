-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.SaveButton.useSaveButtonProps
-- Decompile time: 1.43 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local SlotBasedEditorAnalytics = require(Parent.AvatarExperienceAnalytics).Surfaces.SlotBasedEditorAnalytics
local SaveStatusEnum = require(AvatarExperienceSave.Enums.SaveStatusEnum)
local useAvatarSaveContext = require(AvatarExperienceSave.Context.useAvatarSaveContext)
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute

return function()
    -- Line: 22
    -- upvalues: useAvatarRoute (val), useAvatarSaveContext (val), SignalsReact (val), React (val), SaveStatusEnum (val)
    -- upvalues: SlotBasedEditorAnalytics (val)
    local u1 = useAvatarRoute()
    local v1 = useAvatarSaveContext()
    local getSaveEligibilityStatusSignal = v1.getSaveEligibilityStatusSignal
    local trySaveAvatar = v1.trySaveAvatar
    local u9 = SignalsReact.useSignalState(getSaveEligibilityStatusSignal)
    local useMemo = React.useMemo
    local v2 = {u9, u1.isOverlayVisible}
    local u16 = useMemo(
        function() -- Line: 31; upvalues: u9 (val), SaveStatusEnum (upval), u1 (val)
            local isOverlayVisible = true

            if u9 == SaveStatusEnum.Eligible then
                isOverlayVisible = u1.isOverlayVisible
            end

            return isOverlayVisible
        end,
        v2
    )
    local v3 = {u16, trySaveAvatar}

    return {
        disabled = u16,
        onActivated = React.useCallback(
            function() -- Line: 35; upvalues: u16 (val), trySaveAvatar (val), SlotBasedEditorAnalytics (upval)
                if not u16 and trySaveAvatar then
                    trySaveAvatar()
                    SlotBasedEditorAnalytics.trackSaveClick()
                end
            end,
            v3
        ),
    }
end