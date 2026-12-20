-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Logger
-- Decompile time: 1.64 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local Lumberyak = require(CrossExperience.dependencies).Lumberyak
local v1 = Lumberyak.Logger.new(nil, "CrossExperience")

v1:addSink({
    maxLevel = game:DefineFastString("CrossExpEventLoggingLevel", Lumberyak.Logger.Levels.Error),
    log = function(a1, a2, a3) -- Line: 13
        print(a2)
    end,
})

return v1