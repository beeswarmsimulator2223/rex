-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SaveAvatarFlow.useSaveAvatarFlowViewModel
-- Decompile time: 8.81 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local useLocalization = Localization.Hooks.useLocalization

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)
require(AvatarWorkshop.Stores.Creators.createSaveAvatarFlowStore)

local getSaveAvatarFlowStore = require(AvatarWorkshop.Stores.Getters.getSaveAvatarFlowStore)
local useCanUseCustomOutfitNames = require(AvatarWorkshop.Hooks.useCanUseCustomOutfitNames)
local useDismissToast = require(AvatarWorkshop.Hooks.useDismissToast)
local useShowToast = require(AvatarWorkshop.Hooks.useShowToast)
local SaveAvatarFlowStepEnum = require(AvatarWorkshop.Enums.SaveAvatarFlowStepEnum)

require(script.Parent.SaveAvatarFlowView)

local ButtonVariant = Foundation.Enums.ButtonVariant
local u63 = {
    OutfitLimitReached = "Feature.Avatar.Message.ReachedMaxOutfits",
    InvalidName = "Feature.Avatar.Message.InvalidName",
    PermissionDenied = "Feature.Avatar.Message.UnknownErrorCreatingOutfit",
    SaveInProgress = "Feature.Avatar.Message.UnknownErrorCreatingOutfit",
    Other = "Feature.Avatar.Message.UnknownErrorCreatingOutfit",
}

return function()
    -- Line: 42
    -- upvalues: useSignalState (val), getSaveAvatarFlowStore (val), useCanUseCustomOutfitNames (val), React (val)
    -- upvalues: useLocalization (val), u63 (val), useShowToast (val), useDismissToast (val)
    -- upvalues: SaveAvatarFlowStepEnum (val), ButtonVariant (val)
    local u2 = useSignalState(getSaveAvatarFlowStore)
    local v1 = useSignalState(u2.getStep)
    local v2 = useSignalState(u2.getDuplicateOutfitName)
    local v3 = useSignalState(u2.getDefaultName)
    local v4 = useSignalState(u2.getSaveFailure)
    local v5 = useSignalState(u2.getCanRetry)
    local u20 = useSignalState(u2.getAddedAvatar)
    local u22 = useCanUseCustomOutfitNames()
    local v6 = {u2}

    React.useEffect(
        function() -- Line: 56; upvalues: u2 (val)
            return function() -- Line: 57; upvalues: u2 (upval)
                u2.cancel()
                u2.dismissAddedAvatar()
            end
        end,
        v6
    )

    local v7 = useLocalization({
        tryAgain = "Feature.AvatarWorkshop.Action.TryAgain",
        message = if not v4 then "Feature.Avatar.Message.UnknownErrorCreatingOutfit" else u63[v4],
    })
    local u39 = useShowToast()
    local u41 = useDismissToast()
    local retry = if not v5 then nil else u2.retry
    local cancel = u2.cancel
    local dismissFailure = u2.dismissFailure
    local message = if v1 ~= SaveAvatarFlowStepEnum.SaveFailed then
        nil
    else
        if not v4 then nil else v7.message
    local tryAgain = v7.tryAgain
    local v8 = {u39, u41, message, tryAgain, retry, dismissFailure}

    React.useEffect(
        function()
            -- Line: 79
            -- upvalues: message (val), retry (val), tryAgain (val), ButtonVariant (upval), u39 (val)
            -- upvalues: dismissFailure (val), u41 (val)
            if message == nil then
                return function() -- Line: 81
                end
            end

            local v1 = nil

            if retry then
                v1 = {{text = tryAgain, variant = ButtonVariant.Emphasis, onActivated = retry}}
            end

            local u16 = u39({
                testId = "avatar-workshop-save-avatar-failed-toast",
                title = message,
                actions = v1,
                onDismiss = dismissFailure,
            })

            return function() -- Line: 99; upvalues: u41 (upval), u16 (val)
                u41(u16)
            end
        end,
        v8
    )

    local dismissAddedAvatar = u2.dismissAddedAvatar
    local name = if not u20 then "" else u20.name
    v8 = useLocalization({name = "CommonUI.Features.Label.Avatar"})
    local text = useLocalization({
        text = {
            "Feature.AvatarWorkshop.Message.AvatarAdded",
            avatarName = if name ~= "" then name else v8.name,
        },
    }).text
    local v9 = {u39, dismissAddedAvatar, u20, text}

    React.useEffect(
        function() -- Line: 113; upvalues: u20 (val), u39 (val), text (val), dismissAddedAvatar (val)
            if u20 == nil then
                return
            end

            u39({testId = "avatar-workshop-avatar-added-toast", title = text})
            dismissAddedAvatar()
        end,
        v9
    )

    local confirmAvatar = u2.confirmAvatar
    local v10 = {confirmAvatar, u22}

    return {
        step = v1,
        duplicateOutfitName = v2 or "",
        defaultName = v3,
        onConfirmDuplicate = u2.confirmDuplicate,
        onConfirmAvatar = React.useCallback(
            function(a1) -- Line: 122; upvalues: confirmAvatar (val), u22 (val)
                confirmAvatar(a1, u22)
            end,
            v10
        ),
        onConfirmName = u2.confirmName,
        onCancel = cancel,
    }
end