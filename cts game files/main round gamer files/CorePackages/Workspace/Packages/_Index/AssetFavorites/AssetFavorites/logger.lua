-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AssetFavorites.AssetFavorites.logger
-- Decompile time: 1.08 ms

local AssetFavorites = script:FindFirstAncestor("AssetFavorites")
local v1 = require(AssetFavorites.Parent.Lumberyak).Logger.new(nil, "AssetFavorites")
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