-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Hooks.useAvatarBackgroundImage
-- Decompile time: 1.35 ms

local Parent = script:FindFirstAncestor("PeopleReactView").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local AvatarBackground = require(Parent.DataHydration.AvatarBackground)
local u18 = Signals.createSignal(nil)

return function(a1) -- Line: 11; upvalues: AvatarBackground (val), u18 (val), SignalsReact (val); types: a1: number
    local v1 = AvatarBackground.getAvatarBackgroundStore(false)
    local v2 = SignalsReact.useSignalState(if not (a1 > 0) then u18 else v1.getAndFetchAvatarBackground(a1).data)
    local assetId = v2 and v2.assetId

    if assetId then
        return (AvatarBackground.getAvatarBackgroundImageUrl(assetId))
    end

    return nil
end