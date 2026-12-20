-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.usePlayerCountText
-- Decompile time: 0.66 ms

local Parent = (script:FindFirstAncestor("GameTile")).Parent
local useAbbreviatedNumberLocalization = require(Parent.Localization).Hooks.useAbbreviatedNumberLocalization

return function(a1) -- Line: 5; upvalues: useAbbreviatedNumberLocalization (val); types: a1: number?
    local v1 = useAbbreviatedNumberLocalization(a1)

    if v1 ~= nil and a1 ~= -1 then
        return v1
    end

    return "--"
end