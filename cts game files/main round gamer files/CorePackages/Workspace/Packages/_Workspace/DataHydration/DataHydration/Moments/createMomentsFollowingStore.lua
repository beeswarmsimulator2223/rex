-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createMomentsFollowingStore
-- Decompile time: 1.45 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpClient = require(Parent.HttpClient)

require(script.Parent.MomentsStoreTypes)

local fetchFollowingMoments = require(script.Parent.Requests.fetchFollowingMoments)

return function(a1) -- Line: 12; upvalues: HttpClient (val), fetchFollowingMoments (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    return {
        getFollowing = function(a1)
            -- Line: 16
            -- upvalues: HttpClient (upval), fetchFollowingMoments (upval), u2 (val)
            -- types: a1: string?
            return HttpClient.asPromise(fetchFollowingMoments(a1, u2.network))
        end,
        clear = function() -- Line: 22
        end,
        dispose = function() -- Line: 23
        end,
    }
end