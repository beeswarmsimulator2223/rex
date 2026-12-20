-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.Logger
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("Style")).Parent
local v1 = require(Parent.Lumberyak).Logger.new(nil, "StylePackage")

v1:addSink({
    maxLevel = v1.Levels.Warning,
    log = function(a1, a2, a3) -- Line: 10
        print(a2)
    end,
})

return v1