-- Script path: game:GetService("CorePackages").Packages._Index.React.React.ReactForwardRef
-- Decompile time: 2.76 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console
local ReactSymbols = require(Parent.Shared).ReactSymbols

require(Parent.Shared)

local REACT_FORWARD_REF_TYPE = ReactSymbols.REACT_FORWARD_REF_TYPE
local REACT_MEMO_TYPE = ReactSymbols.REACT_MEMO_TYPE

return {
    forwardRef = function(a1)
        -- Line: 33
        -- upvalues: ReactGlobals (val), REACT_MEMO_TYPE (val), console (val), REACT_FORWARD_REF_TYPE (val)
        -- types: a1: function
        local v1

        if ReactGlobals.__DEV__ then
            if typeof(a1) ~= "table" then
                if typeof(a1) == "function" then
                    v1 = debug.info(a1, "a")

                    if v1 ~= 0 and v1 ~= 2 then
                        console.error("forwardRef render functions accept exactly two parameters: props and ref. %s", if v1 ~= 1 then "Any additional parameter will be undefined." else "Did you forget to use the ref parameter?")
                    end
                else
                    console.error("forwardRef requires a render function but was given %s.", (typeof(a1)))
                end
            elseif a1["$$typeof"] == REACT_MEMO_TYPE then
                console.error("forwardRef requires a render function but received a `memo` component. Instead of forwardRef(memo(...)), use memo(forwardRef(...)).")
            elseif typeof(a1) == "function" then
                v1 = debug.info(a1, "a")

                if v1 ~= 0 and v1 ~= 2 then
                    console.error("forwardRef render functions accept exactly two parameters: props and ref. %s", if v1 ~= 1 then "Any additional parameter will be undefined." else "Did you forget to use the ref parameter?")
                end
            else
                console.error("forwardRef requires a render function but was given %s.", (typeof(a1)))
            end
        end

        v1 = {["$$typeof"] = REACT_FORWARD_REF_TYPE, render = a1}

        if ReactGlobals.__DEV__ then
            local u43 = nil
            local v2 = {
                __index = function(a1, a2) -- Line: 96; upvalues: u43 (ref)
                    if a2 == "displayName" then
                        return u43
                    end

                    return (rawget(a1, a2))
                end,
                __newindex = function(a1, a2, a3) -- Line: 102; upvalues: u43 (ref)
                    if a2 == "displayName" then
                        u43 = a3
                        return
                    end

                    rawset(a1, a2, a3)
                end,
            }

            setmetatable(v1, v2)
        end

        return v1
    end,
}