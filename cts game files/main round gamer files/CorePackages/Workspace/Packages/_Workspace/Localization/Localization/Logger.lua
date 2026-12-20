-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Localization.Localization.Logger
-- Decompile time: 1.47 ms

local Parent = script.Parent.Parent
local v1 = require(Parent.Lumberyak).Logger.new(nil, "LocalizationPackage")

v1:addSink({
    maxLevel = v1.Levels.Warning,
    log = function(a1, a2, a3) -- Line: 10
        print(a2)
    end,
})

return v1