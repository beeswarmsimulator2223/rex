-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Loggers.Loggers.Logger
-- Decompile time: 1.22 ms

local Parent = script.Parent.Parent
local v1 = require(Parent.Lumberyak).Logger.new(nil, "Logger")
local v2 = v1.Levels.fromString((game:DefineFastString("DebugLuaLogLevel", "")))
local u26 = game:DefineFastString("DebugLuaLogPattern", "")

v1:setContext({prefix = "[{loggerName}] - "})

v1:addSink({
    maxLevel = v2,
    log = function(a1, a2, a3) -- Line: 14; upvalues: u26 (val)
        if string.match(a2, u26) then
            print(a2)
        end
    end,
})

return v1