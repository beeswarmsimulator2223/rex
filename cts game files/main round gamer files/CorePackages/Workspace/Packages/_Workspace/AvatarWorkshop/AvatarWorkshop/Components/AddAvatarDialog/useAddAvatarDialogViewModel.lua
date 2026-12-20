-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AddAvatarDialog.useAddAvatarDialogViewModel
-- Decompile time: 3.00 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState

require(AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel)
require(AvatarWorkshop.Stores.AvatarStateTypes)

local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
require(script.Parent.AddAvatarDialogView)

return function(a1)
    -- Line: 27
    -- upvalues: useLocalization (val), useSignalState (val), getAvatarStateStore (val), React (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "Feature.AvatarWorkshop.Heading.AddAvatar",
        body = "Feature.AvatarWorkshop.Description.AddAvatar",
        add = "Feature.Avatar.Label.Add",
        cancel = "Feature.Avatar.Action.Cancel",
        previewFailed = "Feature.Avatar.Message.FailedToLoadAvatar",
        tryAgain = "Feature.AvatarWorkshop.Action.TryAgain",
    })
    local v2 = useSignalState(getAvatarStateStore)
    local u9 = useSignalState(v2.getAvatarState)
    local v3 = useSignalState(v2.getLoadCurrentAvatarFailed)
    local v4, u17 = React.useState(nil)
    local u22 = React.useCallback(
        function(a1) -- Line: 44; upvalues: u17 (val)
            u17(a1)
        end,
        {}
    )
    local v5 = React.useCallback(
        function() -- Line: 48; upvalues: u17 (val)
            u17(nil)
        end,
        {}
    )
    local v6 = {u9, u22}
    local v7 = React.useMemo(
        function() -- Line: 52; upvalues: u9 (val), u22 (val)
            if u9 == nil then
                return nil
            end

            return {avatarState = u9, onBuildFailed = u22}
        end,
        v6
    )
    local onConfirm = a1.onConfirm
    local v8 = {u9, onConfirm}
    v6 = React.useCallback(
        function() -- Line: 63; upvalues: u9 (val), onConfirm (val)
            if u9 then
                onConfirm(u9)
            end
        end,
        v8
    )
    local v9 = {previewProps = v7}
    v8 = false

    if u9 == nil then
        v8 = v3
    end

    v9.hasLoadFailed = v8
    v9.onRetryLoad = v2.loadCurrentAvatar
    v8 = false

    if u9 ~= nil then
        v8 = v4 == u9
    end

    v9.hasPreviewFailed = v8
    v9.onRetryPreview = v5
    v9.onConfirm = v6
    v9.onCancel = a1.onCancel
    v9.titleText = v1.title
    v9.bodyText = v1.body
    v9.addText = v1.add
    v9.cancelText = v1.cancel
    v9.previewFailedText = v1.previewFailed
    v9.tryAgainText = v1.tryAgain

    return v9
end