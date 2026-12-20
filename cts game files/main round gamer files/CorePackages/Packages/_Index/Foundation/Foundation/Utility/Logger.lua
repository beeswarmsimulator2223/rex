-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.Logger
-- Decompile time: 1.77 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local Lumberyak = require(Parent.Lumberyak)
local Logger = Lumberyak.Logger
local u12 = {maxLevel = Logger.Levels.Info}

function u12.log(a1, a2, a3) -- Line: 18; upvalues: Logger (val)
    if a3.level ~= Logger.Levels.Error and a3.level ~= Logger.Levels.Warning then
        print(a2)
        return
    end

    warn(a2)
end

local function v1(a1) -- Line: 27; upvalues: Lumberyak (val), u12 (val)
    local v1 = Lumberyak.Logger.new(nil, a1)
    v1:setContext({prefix = "[{loggerName} - {level}] - "})
    v1:addSink(u12)

    return v1
end

local v2 = Lumberyak.Logger.new(nil, "Foundation")

v2:setContext({prefix = "[{loggerName} - {level}] - "})
v2:addSink(u12)

local v3 = {
    foundationSink = u12,
    setLogLevel = function(self, a2) -- Line: 38; types: a2: string
        self.foundationSink.maxLevel = a2
        self:addSink(self.foundationSink)
    end,
    enableTraceLog = function(a1) -- Line: 42; upvalues: Logger (val)
        a1:setLogLevel(Logger.Levels.Trace)
    end,
}
local v4 = {__index = v2}

setmetatable(v3, v4)

return v3