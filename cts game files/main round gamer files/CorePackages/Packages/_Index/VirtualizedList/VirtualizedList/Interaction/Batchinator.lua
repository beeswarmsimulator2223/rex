-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Interaction.Batchinator
-- Decompile time: 2.37 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local u9 = {}

function u9.runAfterInteractions(a1, a2) -- Line: 20; types: a2: function
    a2()
    return nil
end

local u11 = {}
u11.__index = u11

function u11.new(a1, a2) -- Line: 64; upvalues: u11 (val); types: a1: function, a2: number
    local v1 = setmetatable(
        {},
        u11
    )
    v1._delay = a2
    v1._callback = a1

    return v1
end

function u11.dispose(a1, a2) -- Line: 71; types: a1: table, a2: table?
    local v1 = if not a2 then {abort = false} else a2

    if a1._taskHandle then
        a1._taskHandle.cancel()

        if not v1.abort then
            a1._callback()
        end

        a1._taskHandle = nil
    end
end

function u11.schedule(a1) -- Line: 85; upvalues: setTimeout (val), u9 (val), clearTimeout (val)
    if a1._taskHandle then
        return
    end

    local u5 = setTimeout(
        function() -- Line: 90; upvalues: a1 (val), u9 (upval)
            a1._taskHandle = u9:runAfterInteractions(function() -- Line: 91; upvalues: a1 (upval)
                a1._taskHandle = nil
                a1._callback()
            end)
        end,
        a1._delay
    )
    a1._taskHandle = {
        cancel = function() -- Line: 100; upvalues: clearTimeout (upval), u5 (val)
            return clearTimeout(u5)
        end,
    }
end

return u11