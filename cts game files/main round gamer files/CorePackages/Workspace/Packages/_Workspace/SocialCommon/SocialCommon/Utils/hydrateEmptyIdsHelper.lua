-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.hydrateEmptyIdsHelper
-- Decompile time: 1.26 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local Promise = require(Parent.Promise)
local Cryo = require(Parent.Cryo)

require(Parent.LuauPolyfill)

return function(a1) -- Line: 18; upvalues: Promise (val), Cryo (val); types: a1: table
    local ids = a1.ids
    local selector = a1.selector
    local hydrate = a1.hydrate

    if not ids then
        return Promise.resolve()
    end

    local v1 = Cryo.List.filter(
        ids,
        function(a1) -- Line: 27; upvalues: selector (val)
            return selector(a1) == nil
        end
    )

    if #v1 > 0 then
        return (hydrate(v1))
    end

    return (Promise.resolve())
end