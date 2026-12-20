-- Script path: game:GetService("CorePackages").Packages._Index.lumberyak.lumberyak.MockLogger
-- Decompile time: 0.77 ms

local u0 = {}
u0.Levels = {
    Error = "MockError",
    Warning = "MockWarning",
    Info = "MockInfo",
    Debug = "MockDebug",
    Trace = "MockTrace",
    fromString = function() -- Line: 12
        return "MockInfo"
    end,
}
u0.__index = u0

function u0.new() -- Line: 19; upvalues: u0 (val)
    return (setmetatable(
        {},
        u0
    ))
end

function u0.setParent() -- Line: 23
end

function u0.setContext() -- Line: 26
end

function u0.addSink() -- Line: 29
end

function u0.error() -- Line: 32
end

function u0.warning() -- Line: 35
end

function u0.info() -- Line: 38
end

function u0.debug() -- Line: 41
end

function u0.trace() -- Line: 44
end

return u0