-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Utilities.createSignalMap
-- Decompile time: 2.87 ms

local Parent = script:FindFirstAncestor("CoreScriptsRoactCommon").Parent
local Signals = require(Parent.Signals)
local Cryo = require(Parent.Cryo)

return function(a1) -- Line: 22; upvalues: Signals (val), Cryo (val); types: a1: table?
    local v1 = {}
    local v2 = 0

    if a1 then
        for k, v in pairs(a1) do
            v1[k] = v
            v2 = v2 + 1
        end
    end

    local u22, u23 = Signals.createSignal(v1)
    local u28, u29 = Signals.createSignal(v2)
    local v3 = Signals.createComputed(function(a1) -- Line: 60; upvalues: u22 (val)
        return u22(a1)
    end)

    return {
        getData = function(a1, a2) -- Line: 35; upvalues: u22 (val); types: a1: userdata
            return u22(a2)[a1]
        end,
        setData = function(a1, a2, a3)
            -- Line: 39
            -- upvalues: u22 (val), Cryo (upval), u29 (val), u28 (val), u23 (val)
            -- types: a1: userdata, a2: userdata
            local v1 = u22(a3)
            local v2 = v1[a1]
            local v3 = Cryo.Dictionary.join(
                v1,
                {[a1] = a2}
            )

            if not v2 then
                u29(u28(a3) + 1)
            end

            u23(v3)
        end,
        removeData = function(a1, a2)
            -- Line: 49
            -- upvalues: u22 (val), Cryo (upval), u29 (val), u28 (val), u23 (val)
            -- types: a1: userdata
            local v1 = u22(a2)

            if v1[a1] then
                local join = Cryo.Dictionary.join
                local v2 = {}
                v2[a1] = Cryo.None
                local v3 = join(v1, v2)

                u29(u28(a2) - 1)
                u23(v3)
            end
        end,
        getCount = u28,
        iterateData = function(a1, a2) -- Line: 64; upvalues: Signals (upval), u22 (val); types: a1: function
            return Signals.createEffect(function() -- Line: 65; upvalues: u22 (upval), a2 (val), a1 (val)
                for k, v in pairs((u22(a2))) do
                    a1(k, v)
                end
            end)
        end,
        getAllData = v3,
    }
end