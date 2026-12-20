-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactFiberStack.new"]
-- Decompile time: 2.45 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console

require(script.Parent.ReactInternalTypes)

local u15 = {}
local u16 = {}
local u19 = nil

if ReactGlobals.__DEV__ then
    u19 = {}
end

local u20 = 0

return {
    createCursor = function(a1) -- Line: 36
        return {current = a1}
    end,
    isEmpty = function() -- Line: 42; upvalues: u20 (ref)
        return u20 == 0
    end,
    pop = function(a1, a2)
        -- Line: 46
        -- upvalues: u20 (ref), ReactGlobals (val), console (val), u19 (ref), u16 (val), u15 (val)
        -- types: a1: table
        if u20 < 1 then
            if ReactGlobals.__DEV__ then
                console.error("Unexpected pop.")
            end

            return
        end

        if ReactGlobals.__DEV__ and a2 ~= u19[u20] then
            console.error("Unexpected Fiber popped.")
        end

        local v1 = u16[u20]

        if v1 ~= u15 then
            a1.current = v1
        else
            a1.current = nil
        end

        u16[u20] = nil

        if ReactGlobals.__DEV__ then
            u19[u20] = nil
        end

        u20 = u20 - 1
    end,
    push = function(a1, a2, a3)
        -- Line: 78
        -- upvalues: u20 (ref), u16 (val), u15 (val), ReactGlobals (val), u19 (ref)
        -- types: a1: table
        u20 = u20 + 1
        local current = a1.current

        if current ~= nil then
            u16[u20] = current
        else
            u16[u20] = u15
        end

        if ReactGlobals.__DEV__ then
            u19[u20] = a3
        end

        a1.current = a2
    end,
    checkThatStackIsEmpty = function() -- Line: 95; upvalues: ReactGlobals (val), u20 (ref), console (val)
        if ReactGlobals.__DEV__ and u20 ~= 0 then
            console.error("Expected an empty stack. Something was not reset properly.")
        end
    end,
    resetStackAfterFatalErrorInDev = function() -- Line: 103; upvalues: ReactGlobals (val), u20 (ref), u16 (val), u19 (ref)
        if ReactGlobals.__DEV__ then
            u20 = 0
            table.clear(u16)
            table.clear(u19)
        end
    end,
}