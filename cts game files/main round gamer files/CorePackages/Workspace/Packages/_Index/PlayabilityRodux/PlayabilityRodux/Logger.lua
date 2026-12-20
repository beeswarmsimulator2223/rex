-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayabilityRodux.PlayabilityRodux.Logger
-- Decompile time: 0.62 ms

local Parent = script.Parent.Parent
local v1 = require(Parent.Lumberyak).Logger.new(nil, "PlayabilityRodux")

v1:addSink({
    maxLevel = v1.Levels.Warning,
    log = function(a1, a2, a3) -- Line: 10
        print(a2)
    end,
})

return v1