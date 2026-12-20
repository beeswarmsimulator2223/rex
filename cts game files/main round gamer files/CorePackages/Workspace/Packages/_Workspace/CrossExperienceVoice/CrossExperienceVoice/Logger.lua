-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Logger
-- Decompile time: 0.70 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local v1 = require(CrossExperienceVoice.dependencies).Lumberyak.Logger.new(nil, "CrossExperienceVoice")

v1:addSink({
    maxLevel = v1.Levels.Info,
    log = function(a1, a2, a3) -- Line: 10
        print(a2)
    end,
})

return v1