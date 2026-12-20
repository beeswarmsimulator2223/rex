-- Script path: game:GetService("CorePackages").Packages._Index.RoduxShareLinks.RoduxShareLinks.Reducers.Invites
-- Decompile time: 1.12 ms

local RoduxShareLinks = script:FindFirstAncestor("RoduxShareLinks")
local Parent = RoduxShareLinks.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local Actions = RoduxShareLinks.Actions
local SetShareInviteLink = require(Actions.SetShareInviteLink)
local ClearShareInviteLink = require(Actions.ClearShareInviteLink)
local u19 = {}

return function(a1)
    -- Line: 13
    -- upvalues: Rodux (val), u19 (val), Cryo (val), SetShareInviteLink (val), ClearShareInviteLink (val)
    local shareLinksNetworking = a1.shareLinksNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[shareLinksNetworking.GenerateLink.Succeeded.name] = function(a1, a2) -- Line: 17; upvalues: Cryo (upval)
        return Cryo.Dictionary.join(
            a1,
            {ShareInviteLink = a2.responseBody}
        )
    end

    v1[SetShareInviteLink.name] = function(a1, a2) -- Line: 21; upvalues: Cryo (upval)
        return Cryo.Dictionary.join(
            a1,
            {ShareInviteLink = a2.shareInviteLink}
        )
    end

    v1[ClearShareInviteLink.name] = function(a1, a2) -- Line: 25; upvalues: Cryo (upval)
        return Cryo.Dictionary.join(
            a1,
            {ShareInviteLink = Cryo.None}
        )
    end

    return createReducer(u19, v1)
end