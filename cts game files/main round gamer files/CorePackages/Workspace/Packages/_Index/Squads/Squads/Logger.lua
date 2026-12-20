-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Logger
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("Squads").Parent
local FFlagDebugSquadLogsEnabled = (require(Parent.SharedFlags)).FFlagDebugSquadLogsEnabled
local v1 = require(Parent.Lumberyak).Logger.new(nil, "Squads")

v1:setContext({prefix = "[Squads] - "})

local v2 = {}
local Debug = if not FFlagDebugSquadLogsEnabled then v1.Levels.Warning else v1.Levels.Debug
v2.maxLevel = Debug

function v2.log(a1, a2, a3) -- Line: 11
    print(a2)
end

v1:addSink(v2)

return v1