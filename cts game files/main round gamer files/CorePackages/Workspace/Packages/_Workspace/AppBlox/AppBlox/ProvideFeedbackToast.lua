-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.ProvideFeedbackToast
-- Decompile time: 3.71 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local CentralOverlay = require(Parent.CentralOverlay)

require(Parent.Foundation)

local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SharedFlags = require(Parent.SharedFlags)
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local useLocalization = Localization.Hooks.useLocalization
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local CentralOverlayType = RobloxAppEnums.CentralOverlayType

require(script.Parent.CheckboxFeedbackFormModal)

local SnackbarWrapper = require(script.Parent.SnackbarWrapper)
local FFlagLuaAppNotInterestedMobileSnackbar = SharedFlags.FFlagLuaAppNotInterestedMobileSnackbar

return React.memo(function(a1)
    -- Line: 41
    -- upvalues: useDispatch (val), useLocalization (val), React (val), SetCentralOverlay (val)
    -- upvalues: CentralOverlayType (val), CloseCentralOverlay (val), SnackbarWrapper (val)
    -- upvalues: FFlagLuaAppNotInterestedMobileSnackbar (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1 = useLocalization({
        giveFeedback = "Feature.GameDetails.Action.GiveFeedback",
        helpUsImprove = "Feature.GameDetails.Message.HelpImproveExperience",
    })
    local useCallback = React.useCallback
    local v2 = {a1.onToastActivated, u2, a1.feedbackFormProps}
    local v3 = useCallback(
        function() -- Line: 48; upvalues: a1 (val), u2 (val), SetCentralOverlay (upval), CentralOverlayType (upval)
            if a1.onToastActivated then
                task.spawn(a1.onToastActivated)
            end

            u2(SetCentralOverlay(CentralOverlayType.CheckboxFeedbackFormModal, a1.feedbackFormProps))
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.onToastDismissed, u2}
    local v5 = useCallback_2(
        function() -- Line: 55; upvalues: a1 (val), u2 (val), CloseCentralOverlay (upval)
            if a1.onToastDismissed then
                task.spawn(a1.onToastDismissed)
            end

            u2(CloseCentralOverlay())
        end,
        v4
    )
    local createElement = React.createElement
    local v6 = {autoDismissDelaySeconds = 5}
    local toastTitle = a1.toastTitle or v1.helpUsImprove
    v6.titleText = toastTitle
    v6.icon = a1.toastIcon
    v6.buttonText = if not FFlagLuaAppNotInterestedMobileSnackbar then
        a1.toastButtonText or v1.giveFeedback
    else
        if not a1.hideToastButton then a1.toastButtonText or v1.giveFeedback else nil
    v6.onButtonActivated = v3
    v6.closeSnackbar = v5

    return createElement(SnackbarWrapper, v6)
end)