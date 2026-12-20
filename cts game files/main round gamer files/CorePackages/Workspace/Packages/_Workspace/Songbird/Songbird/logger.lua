-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.logger
-- Decompile time: 1.30 ms

local Songbird = script:FindFirstAncestor("Songbird")
local v1 = require(Songbird.Parent.Lumberyak).Logger.new(nil, "Songbird")
local success, err = pcall(function() -- Line: 7
    return {
        level = game:DefineFastString("DebugLuaLogLevel", ""),
        pattern = game:DefineFastString("DebugLuaLogPattern", ""),
    }
end)

if not success then
    err = {level = "debug", pattern = ""}
end

v1:setContext({prefix = "[{loggerName} - {level}] - "})

v1:addSink({
    maxLevel = v1.Levels.fromString(err.level),
    log = function(a1, a2, a3) -- Line: 24; upvalues: err (ref)
        if a2:match(err.pattern) then
            print(a2)
        end
    end,
})

return v1