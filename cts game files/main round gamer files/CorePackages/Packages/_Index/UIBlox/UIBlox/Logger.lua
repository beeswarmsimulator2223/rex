-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Logger
-- Decompile time: 1.55 ms

local Parent = script.Parent.Parent
local Lumberyak = require(Parent.Lumberyak)
local Logger = Lumberyak.Logger
local u9 = {maxLevel = Logger.Levels.Info}

function u9.log(a1, a2, a3) -- Line: 18; upvalues: Logger (val)
    if a3.level ~= Logger.Levels.Error and a3.level ~= Logger.Levels.Warning then
        print(a2)
        return
    end

    warn(a2)
end

local function v1(a1) -- Line: 27; upvalues: Lumberyak (val), u9 (val)
    local v1 = Lumberyak.Logger.new(nil, a1)
    v1:setContext({prefix = "[{loggerName} - {level}] - "})
    v1:addSink(u9)

    return v1
end

local v2 = Lumberyak.Logger.new(nil, "UIBlox")

v2:setContext({prefix = "[{loggerName} - {level}] - "})
v2:addSink(u9)

local v3 = {
    uibloxSink = u9,
    setLogLevel = function(self, a2) -- Line: 38; types: a2: string
        self.uibloxSink.maxLevel = a2
        self:addSink(self.uibloxSink)
    end,
    enableTraceLog = function(a1) -- Line: 42; upvalues: Logger (val)
        a1:setLogLevel(Logger.Levels.Trace)
    end,
}
local v4 = {__index = v2}

setmetatable(v3, v4)

return v3