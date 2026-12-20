-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Logger
-- Decompile time: 5.41 ms

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local FFlagDebugSquadLogsEnabled = (require(Parent.SharedFlags)).FFlagDebugSquadLogsEnabled
local v1 = require(Parent.Lumberyak).Logger.new(nil, "SquadsCore")

v1:setContext({prefix = "[SquadsCore] - "})

local v2 = {}
local Debug = if not FFlagDebugSquadLogsEnabled then v1.Levels.Warning else v1.Levels.Debug
v2.maxLevel = Debug

function v2.log(a1, a2, a3) -- Line: 12
    print(a2)
end

v1:addSink(v2)

return v1