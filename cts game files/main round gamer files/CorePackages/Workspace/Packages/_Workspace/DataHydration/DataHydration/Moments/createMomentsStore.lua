-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createMomentsStore
-- Decompile time: 1.27 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpClient = require(Parent.HttpClient)

require(script.Parent.MomentsStoreTypes)

local fetchMomentsByIds = require(script.Parent.Requests.fetchMomentsByIds)

return function(a1) -- Line: 13; upvalues: HttpClient (val), fetchMomentsByIds (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    return {
        getMomentsByIds = function(a1, a2)
            -- Line: 16
            -- upvalues: HttpClient (upval), fetchMomentsByIds (upval), u2 (val)
            -- types: a1: table, a2: string?
            return HttpClient.asPromise(fetchMomentsByIds(a1, u2.network, a2))
        end,
    }
end