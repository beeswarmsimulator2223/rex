-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.createRequestQueue
-- Decompile time: 2.21 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local FFlagSduiReleaseSearchResultsPageState = require(Parent.SharedFlags).FFlagSduiReleaseSearchResultsPageState

return function() -- Line: 5; upvalues: FFlagSduiReleaseSearchResultsPageState (val)
    local u0 = {}
    local u1 = 1

    return {
        push = function(a1) -- Line: 12; upvalues: u0 (val), u1 (ref); types: a1: string
            if u0[a1] == nil then
                u0[a1] = u1
                u1 = u1 + 1
            end
        end,
        pop = function(a1) -- Line: 19; upvalues: u0 (val); types: a1: number
            local v1
            local v2 = {}

            for i, j in u0 do
                table.insert(v2, i)
            end

            table.sort(
                v2,
                function(a1, a2) -- Line: 24; upvalues: u0 (upval)
                    return u0[a1] < u0[a2]
                end
            )

            if not (a1 < #v2) then
                table.clear(u0)
                return v2
            end

            local v3 = {}

            for k = 1, a1 do
                v1 = v2[k]
                table.insert(v3, v1)

                u0[v1] = nil
            end

            return v3
        end,
        isEmpty = function() -- Line: 42; upvalues: u0 (val)
            for i, j in u0 do
                return false
            end

            return true
        end,
        hasItem = function(a1) -- Line: 49; upvalues: u0 (val); types: a1: string
            return u0[a1] ~= nil
        end,
        remove = if not FFlagSduiReleaseSearchResultsPageState then
            nil
        else
            function(a1) -- Line: 53; upvalues: u0 (val); types: a1: string
                u0[a1] = nil
            end,
        clear = function() -- Line: 57; upvalues: u0 (val), u1 (ref)
            table.clear(u0)

            u1 = 1
        end,
    }
end