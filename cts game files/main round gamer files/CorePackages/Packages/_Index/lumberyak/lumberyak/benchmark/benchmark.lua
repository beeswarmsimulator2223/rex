-- Script path: game:GetService("CorePackages").Packages._Index.lumberyak.lumberyak.benchmark.benchmark
-- Decompile time: 5.67 ms

local v1, v2
local Logger = require(game.LoadedCode.Packages.Lumberyak.Logger)

local function timeit(a1, a2) -- Line: 5
    local v1 = a1()
    local v2 = tick()

    for i = 1, 2000000 do
        a2(v1)
    end

    return (tick() - v2) / 2000000
end

local function callSimple(a1) -- Line: 15
    a1:info("foo")
end

local function callInterp(a1) -- Line: 19
    a1:info("foo {}", 2)
end

local function empty() -- Line: 38
    return {
        info = function() -- Line: 40
        end,
    }
end

local u19 = timeit(empty, callSimple)
local v3 = timeit(empty, callInterp)
local v4 = {
    ["Log level off"] = function() -- Line: 44; upvalues: Logger (val)
        local u0 = 0
        local v1 = {
            maxLevel = Logger.Levels.Error,
            log = function(a1, a2, a3) -- Line: 48; upvalues: u0 (ref)
                u0 = u0 + a3.number
            end,
        }
        local v2 = Logger.new()

        v2:setContext({number = 1})
        v2:addSink(v1)

        return v2
    end,
    ["Simple logger"] = function() -- Line: 23; upvalues: Logger (val)
        local u0 = 0
        local v1 = {
            maxLevel = Logger.Levels.Info,
            log = function(a1, a2, a3) -- Line: 27; upvalues: u0 (ref)
                u0 = u0 + a3.number
            end,
        }
        local v2 = Logger.new()

        v2:setContext({number = 1})
        v2:addSink(v1)

        return v2
    end,
    ["Short chain"] = function() -- Line: 59; upvalues: Logger (val)
        local u0 = 0
        local v1 = {
            maxLevel = Logger.Levels.Info,
            log = function(a1, a2, a3) -- Line: 63; upvalues: u0 (ref)
                u0 = u0 + a3.number
            end,
        }
        local v2 = Logger.new()
        local v3 = v2:new()

        v2:setContext({number = 1})
        v2:addSink(v1)

        return v3
    end,
    ["Long chain"] = function() -- Line: 75; upvalues: Logger (val)
        local u0 = 0
        local v1 = {
            maxLevel = Logger.Levels.Info,
            log = function(a1, a2, a3) -- Line: 79; upvalues: u0 (ref)
                u0 = u0 + a3.number
            end,
        }
        local v2 = Logger.new()

        v2:setContext({number = 1})
        v2:addSink(v1)

        return (v2:new():new():new():new())
    end,
    ["Many sinks"] = function() -- Line: 94; upvalues: Logger (val)
        local u0 = 0
        local v1 = {
            maxLevel = Logger.Levels.Error,
            log = function(a1, a2, a3) -- Line: 98; upvalues: u0 (ref)
                u0 = u0 + a3.number
            end,
        }
        local v2 = {
            maxLevel = Logger.Levels.Warning,
            log = function(a1, a2, a3) -- Line: 104; upvalues: u0 (ref)
                u0 = u0 + a3.number
            end,
        }
        local v3 = {
            maxLevel = Logger.Levels.Info,
            log = function(a1, a2, a3) -- Line: 110; upvalues: u0 (ref)
                u0 = u0 + a3.number
            end,
        }
        local v4 = {
            maxLevel = Logger.Levels.Debug,
            log = function(a1, a2, a3) -- Line: 116; upvalues: u0 (ref)
                u0 = u0 + a3.number
            end,
        }
        local v5 = {
            maxLevel = Logger.Levels.Trace,
            log = function(a1, a2, a3) -- Line: 122; upvalues: u0 (ref)
                u0 = u0 + a3.number
            end,
        }
        local v6 = Logger.new()

        v6:setContext({number = 1})
        v6:addSink(v1)
        v6:addSink(v2)
        v6:addSink(v3)
        v6:addSink(v4)
        v6:addSink(v5)

        return v6
    end,
}

local function fmt(a1, a2, a3) -- Line: 148; upvalues: u19 (val)
    print(string.format("%-40s %0.3e [%0.4fx]", a1 .. " - " .. a2, a3, a3 / u19))
end

print(string.format("%-40s %0.3e [%0.4fx]", "Empty function - Simple", u19, u19 / u19))
print(string.format("%-40s %0.3e [%0.4fx]", "Empty function - Interpolation", v3, v3 / u19))

for k, v in pairs(v4) do
    v1 = timeit(v, callSimple)
    print(string.format("%-40s %0.3e [%0.4fx]", k .. " - Simple", v1, v1 / u19))

    v2 = timeit(v, callInterp)
    print(string.format("%-40s %0.3e [%0.4fx]", k .. " - Interpolation", v2, v2 / u19))
end