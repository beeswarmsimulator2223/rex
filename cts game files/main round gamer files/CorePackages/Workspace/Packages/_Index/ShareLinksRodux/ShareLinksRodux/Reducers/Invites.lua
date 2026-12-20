-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ShareLinksRodux.ShareLinksRodux.Reducers.Invites
-- Decompile time: 1.05 ms

local Parent_2 = script.Parent.Parent
local Actions = Parent_2.Actions
local Parent = Parent_2.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local SetShareInviteLink = require(Actions.SetShareInviteLink)
local ClearShareInviteLink = require(Actions.ClearShareInviteLink)
local u17 = {}

return function(a1)
    -- Line: 14
    -- upvalues: Rodux (val), u17 (val), Cryo (val), SetShareInviteLink (val), ClearShareInviteLink (val)
    local shareLinksNetworking = a1.shareLinksNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[shareLinksNetworking.GenerateLink.Succeeded.name] = function(a1, a2) -- Line: 18; upvalues: Cryo (upval)
        return Cryo.Dictionary.join(
            a1,
            {ShareInviteLink = a2.responseBody}
        )
    end

    v1[SetShareInviteLink.name] = function(a1, a2) -- Line: 22; upvalues: Cryo (upval)
        return Cryo.Dictionary.join(
            a1,
            {ShareInviteLink = a2.shareInviteLink}
        )
    end

    v1[ClearShareInviteLink.name] = function(a1, a2) -- Line: 26; upvalues: Cryo (upval)
        return Cryo.Dictionary.join(
            a1,
            {ShareInviteLink = Cryo.None}
        )
    end

    return createReducer(u17, v1)
end