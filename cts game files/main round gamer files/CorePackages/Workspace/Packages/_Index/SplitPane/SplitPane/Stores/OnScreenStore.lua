-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Stores.OnScreenStore
-- Decompile time: 2.03 ms

local Parent = (script:FindFirstAncestor("SplitPane")).Parent
local Signals = require(Parent.Signals)
local u9 = {}

local function getOrCreateEntry(a1) -- Line: 22; upvalues: u9 (val), Signals (val); types: a1: string
    local v1 = u9[a1]

    if v1 == nil then
        local v2, v3 = Signals.createSignal(nil)
        u9[a1] = {get = v2, set = v3}
    end

    return v1
end

return {
    setRouteOnScreen = function(a1, a2) -- Line: 32; upvalues: u9 (val), Signals (val); types: a1: string, a2: table?
        local v1 = u9[a1]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(nil)
            u9[a1] = {get = v2, set = v3}
        end

        v1.set(a2)
    end,
    getRouteOnScreen = function(a1, a2) -- Line: 36; upvalues: u9 (val), Signals (val); types: a2: string
        local v1 = u9[a2]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(nil)
            u9[a2] = {get = v2, set = v3}
        end

        return v1.get(a1)
    end,
    _resetForTest = function() -- Line: 40; upvalues: u9 (val)
        table.clear(u9)
    end,
}