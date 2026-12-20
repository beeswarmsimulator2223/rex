-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.NetworkStatus.installReducer
-- Decompile time: 2.28 ms

local Rodux = require(script.Parent.Rodux)
local Cryo = require(script.Parent.Parent.Cryo)
local buildActionName = require(script.Parent.buildActionName)

return function(a1) -- Line: 11; upvalues: Rodux (val), buildActionName (val), Cryo (val)
    return function() -- Line: 12; upvalues: Rodux (upval), buildActionName (upval), a1 (val), Cryo (upval)
        local createReducer = Rodux.createReducer
        local v1 = {}
        local v2 = buildActionName(a1)

        v1[v2] = function(a1, a2) -- Line: 14; upvalues: Cryo (upval); types: a2: table
            local v1 = {}

            if #a2.ids ~= 0 then
                local v2

                for i, v in ipairs(a2.ids) do
                    v2 = a2.keymapper(v)
                    v1[v2] = a2.status
                end
            else
                v1[a2.keymapper()] = a2.status
            end

            return Cryo.Dictionary.join(a1, v1)
        end

        return createReducer(
            {},
            v1
        )
    end
end