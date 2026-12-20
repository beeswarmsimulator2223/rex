-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.Captures
-- Decompile time: 0.99 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local CapturesRetrieved = require(Parent_2.Actions.CapturesRetrieved)

require(Parent_2.Types)

local createReducer = Rodux.createReducer
local v1 = {}

v1[CapturesRetrieved.name] = function(a1, a2) -- Line: 14; types: a1: table
    return a2.captures
end

return createReducer(
    {},
    v1
)