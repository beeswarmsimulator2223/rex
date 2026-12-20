-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared["UninitializedState.roblox"]
-- Decompile time: 0.70 ms

local console = require(script.Parent.console)
local Parent_2 = script.Parent.Parent
local ReactGlobals = require(Parent_2.ReactGlobals)
local v1 = {}
local v2 = {
    __metatable = "UninitializedState",
    __index = function(a1, a2) -- Line: 26; upvalues: ReactGlobals (val), console (val)
        if ReactGlobals.__DEV__ then
            console.warn("Attempted to access uninitialized state. Use setState to initialize state")
        end

        return nil
    end,
    __newindex = function(a1, a2) -- Line: 34; upvalues: ReactGlobals (val), console (val)
        if ReactGlobals.__DEV__ then
            console.error("Attempted to directly mutate state. Use setState to assign new values to state.")
        end

        return nil
    end,
    __tostring = function(a1) -- Line: 42
        return "<uninitialized component state>"
    end,
}

setmetatable(v1, v2)

return v1