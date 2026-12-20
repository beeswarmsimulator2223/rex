-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InternalHttpStore.InternalHttpStore.GlobalHandlers.createCancelRequestHandler
-- Decompile time: 1.49 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)
local HttpSessionTracker = require(Parent_2.HttpSessionTracker)

require(Parent_2.HttpStoreTypes)

return function(a1) -- Line: 11; upvalues: HttpSessionTracker (val), Signals (val)
    local u3 = HttpSessionTracker.currentSession()
    return Signals.createComputed(function(a1_2) -- Line: 13; upvalues: a1 (val), u3 (val), HttpSessionTracker (upval)
        local v1 = a1(a1_2)

        if u3 ~= HttpSessionTracker.currentSession() then
            return {status = "Failed", cancelled = true, config = v1.config}
        end

        return v1
    end)
end