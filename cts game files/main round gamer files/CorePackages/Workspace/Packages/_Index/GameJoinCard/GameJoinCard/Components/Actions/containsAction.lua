-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.containsAction
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("GameJoinCard")).Parent
require(Parent.DataHydration)

return function(a1, a2) -- Line: 8; types: a2: string
    if a1 ~= nil and a1.actions ~= nil then
        for i, j in a1.actions do
            if j.type == a2 then
                return true
            end
        end

        return false
    end

    return false
end