-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.Logger
-- Decompile time: 0.79 ms

local Parent = (script:FindFirstAncestor("GameDetailRodux")).Parent
local v1 = require(Parent.Lumberyak).Logger.new(nil, "GameDetailRodux")

v1:addSink({
    maxLevel = v1.Levels.Warning,
    log = function(a1, a2, a3) -- Line: 10
        print(a2)
    end,
})

return v1