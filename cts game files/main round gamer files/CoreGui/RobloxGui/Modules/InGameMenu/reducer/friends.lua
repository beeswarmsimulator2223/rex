-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.reducer.friends
-- Decompile time: 1.44 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Cryo = InGameMenuDependencies.Cryo
local Rodux = InGameMenuDependencies.Rodux
local Parent_2 = script.Parent.Parent
local SetFriendStatus = require(Parent_2.Actions.SetFriendStatus)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetFriendStatus.name] = function(a1, a2) -- Line: 12; upvalues: Cryo (val)
    local userId = a2.userId
    local friendStatus = a2.friendStatus
    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[userId] = friendStatus or Cryo.None

    return join(a1, v1)
end

return createReducer(
    {},
    v1
)