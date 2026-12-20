-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.consoleWithStackDev
-- Decompile time: 1.31 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local console = LuauPolyfill.console
local Array = LuauPolyfill.Array
local ReactSharedInternals = require(script.Parent.ReactSharedInternals)
local printWarning = nil
local v1 = {
    warn = function(a1, ...) -- Line: 26; upvalues: ReactGlobals (val), printWarning (ref)
        if ReactGlobals.__DEV__ then
            printWarning(
                "warn",
                a1,
                {...}
            )
        end
    end,
    error = function(a1, ...) -- Line: 31; upvalues: ReactGlobals (val), printWarning (ref)
        if ReactGlobals.__DEV__ then
            printWarning(
                "error",
                a1,
                {...}
            )
        end
    end,
}

function printWarning(a1, a2, a3)
    -- Line: 37
    -- upvalues: ReactGlobals (val), ReactSharedInternals (val), Array (val), console (val)
    if ReactGlobals.__DEV__ then
        local v1 = ReactSharedInternals.ReactDebugCurrentFrame.getStackAddendum()

        if v1 ~= "" then
            a2 = a2 .. "%s"
            a3 = Array.slice(a3, 1)

            table.insert(a3, v1)
        end

        local v2 = Array.map(a3, tostring)
        table.insert(v2, 1, "Warning: " .. a2)
        console[a1](unpack(v2))
    end
end

return v1