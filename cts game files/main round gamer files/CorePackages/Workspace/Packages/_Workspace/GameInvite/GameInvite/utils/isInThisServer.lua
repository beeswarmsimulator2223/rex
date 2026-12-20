-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.isInThisServer
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
require(Parent.DataHydration)

return function(a1, a2) -- Line: 6; types: a2: string
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a2 ~= "" then
            v1 = a1.gameId == a2
        end
    end

    return v1
end