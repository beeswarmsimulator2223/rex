-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useFirstSeenImpressionFilter
-- Decompile time: 1.31 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 27; upvalues: React (val)
    local u4 = React.useRef({})
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 30; upvalues: u4 (val)
            u4.current = {}
        end,
        v1
    )

    return React.useCallback(
        function(a1) -- Line: 34; upvalues: u4 (val); types: a1: number
            if u4.current[a1] then
                return false
            end

            u4.current[a1] = true

            return true
        end,
        {}
    )
end