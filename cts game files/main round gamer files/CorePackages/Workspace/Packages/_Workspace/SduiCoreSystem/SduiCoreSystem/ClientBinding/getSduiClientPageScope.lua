-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.getSduiClientPageScope
-- Decompile time: 9.41 ms

local Parent = (script:FindFirstAncestor("SduiCoreSystem")).Parent
local Signals = require(Parent.Signals)
local u12 = setmetatable(
    {},
    {__mode = "v"}
)

local function ensureFieldSignal(a1, a2) -- Line: 17; upvalues: Signals (val); types: a1: table, a2: string
    local v1 = a1[a2]

    if v1 then
        return v1
    end

    local v2, v3 = Signals.createSignal(nil)
    local v4 = {get = v2, set = v3}
    a1[a2] = v4

    return v4
end

return function(a1) -- Line: 40; upvalues: u12 (val), Signals (val); types: a1: string
    local v1 = u12[a1]

    if v1 then
        return v1
    end

    local u3 = {}
    local v2 = {
        get = function(a1) -- Line: 49; upvalues: u3 (val), Signals (upval); types: a1: string
            local v1
            local v2 = u3[a1]

            if not v2 then
                local v3, v4 = Signals.createSignal(nil)
                local v5 = {get = v3, set = v4}
                u3[a1] = v5
                v1 = v5
            else
                v1 = v2
            end

            return v1.get(false)
        end,
        set = function(a1, a2) -- Line: 52; upvalues: u3 (val), Signals (upval); types: a1: string
            local v1
            local v2 = u3[a1]

            if not v2 then
                local v3, v4 = Signals.createSignal(nil)
                local v5 = {get = v3, set = v4}
                u3[a1] = v5
                v1 = v5
            else
                v1 = v2
            end

            v1.set(a2)
        end,
        getSignal = function(a1) -- Line: 55; upvalues: u3 (val), Signals (upval); types: a1: string
            local v1
            local v2 = u3[a1]

            if not v2 then
                local v3, v4 = Signals.createSignal(nil)
                local v5 = {get = v3, set = v4}
                u3[a1] = v5
                v1 = v5
            else
                v1 = v2
            end

            return v1.get
        end,
    }
    u12[a1] = v2

    return v2
end