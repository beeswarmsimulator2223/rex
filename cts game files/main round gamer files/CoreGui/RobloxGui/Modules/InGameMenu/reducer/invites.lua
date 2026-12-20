-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.reducer.invites
-- Decompile time: 1.13 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Cryo = InGameMenuDependencies.Cryo
local Rodux = InGameMenuDependencies.Rodux
local Parent_2 = script.Parent.Parent
local ReceivedUserInviteStatus = require(Parent_2.Actions.ReceivedUserInviteStatus)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ReceivedUserInviteStatus.name] = function(a1, a2) -- Line: 12; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {[a2.userId] = a2.inviteStatus}
    )
end

return createReducer(
    {},
    v1
)