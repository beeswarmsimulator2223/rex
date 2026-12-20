-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.Logger
-- Decompile time: 0.91 ms

local Parent_2 = script.Parent.Parent
local v1 = require(Parent_2.Lumberyak).Logger.new(nil, "TextChannelWindow")

v1:addSink({
    maxLevel = v1.Levels.Warning,
    log = function(a1, a2, a3) -- Line: 8
        print(a2)
    end,
})

return v1