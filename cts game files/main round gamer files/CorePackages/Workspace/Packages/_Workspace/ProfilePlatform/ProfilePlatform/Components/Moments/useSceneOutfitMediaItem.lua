-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.useSceneOutfitMediaItem
-- Decompile time: 16.50 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.MomentsCommon)
require(Parent.DataHydration.MomentsStoreTypes)

local MomentsGetPostAssetStore = require(Parent.DataHydration.MomentsGetPostAssetStore)
local UserLib = require(Parent.UserLib)
local readSceneOutfitIdFromPost = require(script.Parent.readSceneOutfitIdFromPost)
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local RbxthumbTypes = UserLib.Utils.Constants.RbxthumbTypes
local u41 = Signals.createSignal(nil)

return function(a1, a2)
    -- Line: 40
    -- upvalues: SignalsReact (val), MomentsGetPostAssetStore (val), u41 (val), React (val)
    -- upvalues: readSceneOutfitIdFromPost (val), getRbxthumbWithTypeSizeAndOptions (val), RbxthumbTypes (val)
    local v1
    local postAssetId = if not (a1.metadata.isMomentScene == true) then
        0
    else
        if a1.postAsset == nil then 0 else a1.postAsset.postAssetId
    local u26 = SignalsReact.useSignalState(if not (postAssetId > 0) then u41 else MomentsGetPostAssetStore(false).getAndFetchPostAsset(postAssetId).data)
    local v2 = {u26}
    local v3 = React.useMemo(
        function()
            -- Line: 46
            -- upvalues: u26 (val), readSceneOutfitIdFromPost (upval), getRbxthumbWithTypeSizeAndOptions (upval)
            -- upvalues: RbxthumbTypes (upval)
            local v1

            if (if u26 == nil then nil else readSceneOutfitIdFromPost(u26)) == nil then
                return nil
            end

            return Content.fromUri(getRbxthumbWithTypeSizeAndOptions(tostring(v1), RbxthumbTypes.Outfit, 420))
        end,
        v2
    )

    if not v1 then
        return {mediaItem = a2}
    end

    local v4 = table.clone(a2)
    v4.captureType = Enum.CaptureType.Screenshot
    v4.posterContent = nil

    return {mediaItem = v4, scenePoster = v3}
end