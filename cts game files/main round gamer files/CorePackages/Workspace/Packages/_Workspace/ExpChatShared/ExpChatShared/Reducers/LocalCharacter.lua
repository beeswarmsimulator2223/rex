-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Reducers.LocalCharacter
-- Decompile time: 1.23 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Rodux = require(Parent.Rodux)
local LocalCharacterLoaded = require(ExpChatShared.Actions.LocalCharacterLoaded)
local createReducer = Rodux.createReducer
local v1 = {}

v1[LocalCharacterLoaded.name] = function(a1, a2) -- Line: 8
    return a2.character
end

return createReducer(nil, v1)