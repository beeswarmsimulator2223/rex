-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.createMutationLayer
-- Decompile time: 6.02 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)

require(DataHydration.DataHydrationTypes)

return function() -- Line: 10; upvalues: Signals (val), Cryo (val)
    local u0 = {}
    local u1 = {}
    local u2 = {}
    local u3 = {}

    local function getOrCreateMutationSignal(a1)
        -- Line: 18
        -- upvalues: u0 (val), u1 (val), Signals (upval)
        -- types: a1: string
        if not u0[a1] then
            local v1, v2 = Signals.createSignal(nil)
            u0[a1] = v1
            u1[a1] = v2
        end

        return u0[a1], u1[a1]
    end

    return {
        set = function(a1, a2) -- Line: 30; upvalues: u0 (val), u1 (val), Signals (upval), Cryo (upval); types: a1: string
            if not u0[a1] then
                local v1, v2 = Signals.createSignal(nil)
                u0[a1] = v1
                u1[a1] = v2
            end

            local v3 = u0[a1]
            local v4 = u1[a1]
            local v5 = v3(false)

            if type(v5) == "table" and type(a2) == "table" then
                v4((Cryo.Dictionary.union(v5, a2)))
                return
            end

            v4(a2)
        end,
        clear = function(a1) -- Line: 40; upvalues: u1 (val), u3 (ref); types: a1: string
            if u1[a1] then
                u1[a1](nil)
            end

            u3[a1] = nil
        end,
        has = function(a1) -- Line: 47; upvalues: u0 (val); types: a1: string
            if not u0[a1] then
                return false
            end

            return u0[a1](false) ~= nil
        end,
        get = function(a1) -- Line: 57; upvalues: u0 (val); types: a1: string
            if not u0[a1] then
                return nil
            end

            return u0[a1](false)
        end,
        markCommitted = function(a1) -- Line: 65; upvalues: u0 (val), u3 (ref); types: a1: string
            if if u0[a1] then u0[a1](false) ~= nil else false then
                u3[a1] = true
            end
        end,
        isCommitted = function(a1) -- Line: 71; upvalues: u3 (ref); types: a1: string
            return u3[a1] == true
        end,
        drainCommitted = function(a1, a2) -- Line: 77; upvalues: u3 (ref), u0 (val), u1 (val); types: a1: table, a2: function
            local v1
            local v2 = nil
            local v3 = nil

            for i, j in a1, v2, v3 do
                if u3[j] then
                    v1 = u0[j] and u0[j](false) or nil

                    if v1 ~= nil then
                        a2(j, v1)
                    end

                    if u1[j] then
                        u1[j](nil)
                    end

                    u3[j] = nil
                end
            end
        end,
        getMergedResult = function(a1, a2)
            -- Line: 97
            -- upvalues: u2 (ref), u0 (val), u1 (val), Signals (upval), Cryo (upval)
            -- types: a1: string
            if u2[a1] then
                return u2[a1]
            end

            if not u0[a1] then
                local v1, v2 = Signals.createSignal(nil)
                u0[a1] = v1
                u1[a1] = v2
            end

            local u17 = u0[a1]
            local v3 = u1[a1]
            v3 = Signals.createComputed(function(a1) -- Line: 104; upvalues: u17 (val), a2 (val), Cryo (upval)
                local v1 = u17(a1)
                local v2 = a2.data(a1)

                if v1 == nil then
                    return v2
                end

                if type(v1) ~= "table" then
                    return v1
                end

                return (Cryo.Dictionary.join(
                    if type(v2) ~= "table" then {} else v2,
                    v1
                ))
            end)
            u2[a1] = {data = v3, status = a2.status}

            return u2[a1]
        end,
        clearAll = function() -- Line: 127; upvalues: u1 (val), u3 (ref), u2 (ref)
            for i, j in u1 do
                j(nil)
            end

            u3 = {}
            u2 = {}
        end,
    }
end