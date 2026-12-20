-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Middleware.SignalsSquadMiddleware
-- Decompile time: 4.66 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)
local GetSquadExperienceInviteStore = require(SquadsCore.Stores.GetSquadExperienceInviteStore)
local u13 = {}

u13[NetworkingSquads.GetExperienceInvite.Succeeded.name] = function(a1)
    -- Line: 9
    -- upvalues: GetSquadExperienceInviteStore (val)
    GetSquadExperienceInviteStore(false).getExperienceInviteSucceeded(a1.responseBody)
end

u13[NetworkingSquads.VoteForExperienceInvite.Succeeded.name] = function(a1)
    -- Line: 12
    -- upvalues: GetSquadExperienceInviteStore (val)
    GetSquadExperienceInviteStore(false).voteForExperienceInviteSucceeded(a1.responseBody)
end

return function(a1, a2) -- Line: 17; upvalues: u13 (val)
    return function(a1_2) -- Line: 18; upvalues: a1 (val), u13 (upval)
        local v1 = a1(a1_2)
        local v2 = u13[a1_2.type]

        if v2 then
            v2(a1_2)
        end

        return v1
    end
end