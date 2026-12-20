-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Utils.resolveFade
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
require(Parent.React)

return function(a1, a2) -- Line: 13; types: a1: number
    if type(a2) == "number" then
        return a1 + a2 * (1 - a1)
    end

    if a2 ~= nil then
        return a2:map(function(a1_2) -- Line: 17; upvalues: a1 (val); types: a1_2: number
            return a1 + a1_2 * (1 - a1)
        end)
    end

    return a1
end