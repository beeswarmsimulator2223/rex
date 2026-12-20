-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.ServerType
-- Decompile time: 0.97 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local ServerType = require(Parent_2.Enums.ServerType)
local Rodux = require(Parent.Rodux)
local ServerTypeDetected = require(Parent_2.Actions.ServerTypeDetected)
local StandardServer = ServerType.StandardServer
local createReducer = Rodux.createReducer
local v1 = {}

v1[ServerTypeDetected.name] = function(a1, a2) -- Line: 15; types: a2: table
    return a2.serverType
end

return createReducer(StandardServer, v1)