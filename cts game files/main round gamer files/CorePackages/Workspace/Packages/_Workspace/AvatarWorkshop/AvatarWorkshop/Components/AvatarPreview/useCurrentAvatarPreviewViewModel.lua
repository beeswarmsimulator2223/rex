-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.useCurrentAvatarPreviewViewModel
-- Decompile time: 2.26 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Localization = require(Parent.Localization)
local SignalsReact = require(Parent.SignalsReact)
local FFlagAvatarWorkshopPreviewCategoryFocus = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)

require(script.Parent.CurrentAvatarPreviewView)
require(AvatarWorkshop.Constants.InventoryPagesData)

local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 27
    -- upvalues: useSignalState (val), getAvatarStateStore (val), useLocalization (val)
    -- upvalues: FFlagAvatarWorkshopPreviewCategoryFocus (val)
    -- types: a1: table?
    local v1 = useSignalState(getAvatarStateStore)
    local v2 = useSignalState(v1.getAvatarState)
    local v3 = useSignalState(v1.getLoadCurrentAvatarFailed)
    local v4 = useLocalization({
        loadAvatarError = "Feature.Avatar.Message.FailedToLoadAvatar",
        tryAgain = "Feature.AvatarWorkshop.Action.TryAgain",
    })
    local v5 = {avatarState = v2}
    v5.pageData = if not FFlagAvatarWorkshopPreviewCategoryFocus then
        nil
    else
        if not a1 then nil else a1.pageData
    v5.loadFailed = v3
    v5.loadErrorText = v4.loadAvatarError
    v5.tryAgainText = v4.tryAgain
    v5.onTryAgain = v1.loadCurrentAvatar

    return v5
end