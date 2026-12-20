-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Reducers.currentExperienceInviteStatus
-- Decompile time: 0.64 ms

local RoduxSquads = script:FindFirstAncestor("RoduxSquads")
local Parent = RoduxSquads.Parent
local Rodux = require(Parent.Rodux)
local CurrentExperienceInviteStatusUpdated = require(RoduxSquads.Actions).CurrentExperienceInviteStatusUpdated

require(script.Parent.Parent.RoduxSquadsTypes)

return function() -- Line: 12; upvalues: Rodux (val), CurrentExperienceInviteStatusUpdated (val)
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[CurrentExperienceInviteStatusUpdated.name] = function(a1, a2) -- Line: 14; types: a1: boolean
        return a2.payload.isExperienceInvitePending
    end

    return createReducer(false, v1)
end