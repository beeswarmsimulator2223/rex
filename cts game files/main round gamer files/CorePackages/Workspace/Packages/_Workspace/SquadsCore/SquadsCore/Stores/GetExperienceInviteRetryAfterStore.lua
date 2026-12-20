-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Stores.GetExperienceInviteRetryAfterStore
-- Decompile time: 0.94 ms

local Parent = (script:FindFirstAncestor("SquadsCore")).Parent
local Signals = require(Parent.Signals)
local createExperienceInviteRetryAfterStore = require(script.createExperienceInviteRetryAfterStore)

return Signals.createComputed(function() -- Line: 7; upvalues: createExperienceInviteRetryAfterStore (val)
    return createExperienceInviteRetryAfterStore()
end)