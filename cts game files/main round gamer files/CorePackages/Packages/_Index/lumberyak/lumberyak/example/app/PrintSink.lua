-- Script path: game:GetService("CorePackages").Packages._Index.lumberyak.lumberyak.example.app.PrintSink
-- Decompile time: 1.08 ms

local Logger = require(script.Parent.Parent.Parent.Logger)
local u7 = {}

function u7.new(a1) -- Line: 5; upvalues: u7 (val)
    local v1 = {maxLevel = a1}
    setmetatable(v1, u7)

    return v1
end

function u7.log(a1, a2, a3) -- Line: 14; upvalues: Logger (val)
    if a3.level == Logger.Levels.Error then
        error(a2, 5)
        return
    end

    if a3.level == Logger.Levels.Warning then
        warn(a2)
        return
    end

    print(a2)
end

return u7