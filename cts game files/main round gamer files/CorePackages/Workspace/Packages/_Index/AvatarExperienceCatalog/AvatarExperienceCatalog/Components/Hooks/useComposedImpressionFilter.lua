-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useComposedImpressionFilter
-- Decompile time: 0.56 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 28; upvalues: React (val); types: a1: table
    return React.useCallback(
        function(a1_2) -- Line: 33; upvalues: a1 (val); types: a1_2: number
            for i, j in a1 do
                if not j(a1_2) then
                    return false
                end
            end

            return true
        end,
        a1
    )
end