-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HttpStore.HttpStore.HttpStore
-- Decompile time: 1.90 ms

local Parent = script.Parent.Parent
local Signals = require(Parent.Signals)

require(Parent.InternalHttpStore)

local createHttpStore = require(script.Parent.createHttpStore)
local u14 = nil
local v1, v2 = Signals.createSignal(nil)
local u21 = v1
local u22 = v2

return {
    _create = function(a1) -- Line: 24; upvalues: u14 (ref), createHttpStore (val), u22 (ref)
        u14 = createHttpStore(a1)
        u22(u14)

        return u14
    end,
    _dispose = function() -- Line: 30; upvalues: u21 (ref), u22 (ref)
        local v1 = u21()

        if v1 ~= nil then
            v1.cancelAll()
        end

        u22(nil)
    end,
    get = function(a1) -- Line: 38; upvalues: u21 (ref)
        return u21(a1)
    end,
}