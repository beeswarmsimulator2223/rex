-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Logger
-- Decompile time: 0.97 ms

local Parent = script:FindFirstAncestor("RoduxSquads").Parent
local Lumberyak = require(Parent.Lumberyak)
local FFlagDebugSquadLogsEnabled = (require(Parent.SharedFlags)).FFlagDebugSquadLogsEnabled
local v1 = Lumberyak.Logger.new(nil, "RoduxSquads")

v1:setContext({prefix = "[RoduxSquads] - "})

local v2 = {}
local Debug = if not FFlagDebugSquadLogsEnabled then v1.Levels.Warning else v1.Levels.Debug
v2.maxLevel = Debug

function v2.log(a1, a2, a3) -- Line: 13
    print(a2)
end

v1:addSink(v2)

return v1