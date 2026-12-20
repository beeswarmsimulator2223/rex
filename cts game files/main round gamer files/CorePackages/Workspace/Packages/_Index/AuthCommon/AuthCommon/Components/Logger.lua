-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.Logger
-- Decompile time: 0.42 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local v1 = require(Parent.Lumberyak).Logger.new(nil, "Authentication")

v1:addSink({
    maxLevel = v1.Levels.Warning,
    log = function(a1, a2, a3) -- Line: 10
        print(a2)
    end,
})

return v1