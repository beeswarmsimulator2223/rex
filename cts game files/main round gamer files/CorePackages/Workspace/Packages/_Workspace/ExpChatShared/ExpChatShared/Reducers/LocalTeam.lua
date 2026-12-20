-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Reducers.LocalTeam
-- Decompile time: 1.14 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Rodux = require(Parent.Rodux)
local ClientAppLoaded = require(ExpChatShared.Actions.ClientAppLoaded)
local LocalTeamChanged = require(ExpChatShared.Actions.LocalTeamChanged)
local createReducer = Rodux.createReducer
local v1 = {}

v1[LocalTeamChanged.name] = function(a1, a2) -- Line: 9
    return a2.team
end

v1[ClientAppLoaded.name] = function(a1, a2) -- Line: 13
    return a2.team
end

return createReducer(nil, v1)