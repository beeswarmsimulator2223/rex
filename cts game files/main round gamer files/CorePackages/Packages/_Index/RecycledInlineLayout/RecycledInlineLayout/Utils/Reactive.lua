-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Utils.Reactive
-- Decompile time: 1.65 ms

local Parent = script:FindFirstAncestor("RecycledInlineLayout").Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local Signals = require(Parent.Signals)

return {
    isBinding = function(a1) -- Line: 9; upvalues: ReactIs (val)
        return ReactIs.isBinding(a1)
    end,
    isSignal = function(a1) -- Line: 15
        return type(a1) == "function"
    end,
    peek = function(a1) -- Line: 19; upvalues: ReactIs (val)
        if ReactIs.isBinding(a1) then
            return a1:getValue()
        end

        if type(a1) == "function" then
            return a1(false)
        end

        return a1
    end,
    kindOf = function(a1) -- Line: 30; upvalues: ReactIs (val)
        if ReactIs.isBinding(a1) then
            return "binding"
        end

        if type(a1) == "function" then
            return "signal"
        end

        return nil
    end,
    combine = function(a1, a2, a3)
        -- Line: 41
        -- upvalues: React (val), Signals (val)
        -- types: a1: string, a2: table, a3: function
        if a1 == "binding" then
            return React.joinBindings(a2):map(a3)
        end

        return Signals.createComputed(function(a1) -- Line: 45; upvalues: a2 (val), a3 (val)
            local v1 = {}

            for i, j in a2 do
                v1[i] = (j(a1))
            end

            return a3(v1)
        end)
    end,
}