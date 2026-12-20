-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HttpStore.HttpStore.Handlers.createCancelRequestHandler
-- Decompile time: 1.55 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)
local HttpSessionTracker = require(Parent_2.HttpSessionTracker)

require(Parent.InternalHttpStore)

return function(a1) -- Line: 11; upvalues: Signals (val), HttpSessionTracker (val); types: a1: number
    return function(a1_2) -- Line: 12; upvalues: Signals (upval), a1 (val), HttpSessionTracker (upval)
        return Signals.createComputed(function(a1_3)
            -- Line: 13
            -- upvalues: a1_2 (val), a1 (upval), HttpSessionTracker (upval)
            local v1 = a1_2(a1_3)

            if a1 ~= HttpSessionTracker.currentSession() then
                return {status = "Failed", cancelled = true, config = v1.config}
            end

            return v1
        end)
    end
end