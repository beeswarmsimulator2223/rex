-- Script path: game:GetService("CorePackages").Packages._Index.Console.Console.makeConsoleImpl
-- Decompile time: 2.41 ms

local Parent = script.Parent.Parent
local inspect = require(Parent.Collections).inspect

return function() -- Line: 22; upvalues: inspect (val)
    local v1 = {}
    local u1 = 0

    local function indent() -- Line: 26; upvalues: u1 (ref)
        return string.rep("  ", u1)
    end

    function v1.log(a1, ...) -- Line: 30; upvalues: inspect (upval), u1 (ref)
        print((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))
    end

    function v1.debug(a1, ...) -- Line: 40; upvalues: inspect (upval), u1 (ref)
        print((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))
    end

    function v1.info(a1, ...) -- Line: 50; upvalues: inspect (upval), u1 (ref)
        print((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))
    end

    function v1.warn(a1, ...) -- Line: 60; upvalues: inspect (upval), u1 (ref)
        warn((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))
    end

    function v1.error(a1, ...) -- Line: 70; upvalues: inspect (upval), u1 (ref)
        warn((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))
    end

    function v1.group(a1, ...) -- Line: 82; upvalues: inspect (upval), u1 (ref)
        print((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))

        u1 = u1 + 1
    end

    function v1.groupCollapsed(a1, ...) -- Line: 93; upvalues: inspect (upval), u1 (ref)
        print((string.rep("  ", u1)) .. (if typeof(a1) ~= "string" then inspect(a1) else string.format(a1, ...)))

        u1 = u1 + 1
    end

    function v1.groupEnd() -- Line: 105; upvalues: u1 (ref)
        if u1 > 0 then
            u1 = u1 - 1
        end
    end

    return v1
end