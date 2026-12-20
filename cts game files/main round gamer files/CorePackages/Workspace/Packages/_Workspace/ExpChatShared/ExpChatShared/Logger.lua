-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Logger
-- Decompile time: 1.63 ms

local Parent = (script:FindFirstAncestor("ExpChatShared")).Parent
local v1 = require(Parent.Lumberyak).Logger.new(nil, "ExpChat")
local success, err = pcall(function() -- Line: 29
    return {
        level = game:DefineFastString("DebugLuaLogLevel", ""),
        pattern = game:DefineFastString("DebugLuaLogPattern", ""),
    }
end)

if not success then
    err = {level = "debug", pattern = ""}
end

v1:setContext({prefix = "[{loggerName} ({level})] - "})

v1:addSink({
    maxLevel = v1.Levels.fromString(err.level),
    log = function(a1, a2, a3) -- Line: 46; upvalues: err (ref)
        if string.match(a2, err.pattern) then
            print(a2)
        end
    end,
})

return v1