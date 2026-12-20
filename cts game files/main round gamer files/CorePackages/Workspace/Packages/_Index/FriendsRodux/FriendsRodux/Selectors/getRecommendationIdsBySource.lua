-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Selectors.getRecommendationIdsBySource
-- Decompile time: 1.43 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local getDeepValue = require(Parent_2.getDeepValue)

require(Parent_2.roduxFriendsTypes)

local Object = (require(Parent.LuauPolyfill)).Object

return function(a1) -- Line: 9; upvalues: getDeepValue (val), Object (val)
    local keyPath = a1.keyPath
    return function(a1) -- Line: 11; upvalues: getDeepValue (upval), keyPath (val), Object (upval)
        return function(a1_2)
            -- Line: 12
            -- upvalues: getDeepValue (upval), a1 (val), keyPath (upval), Object (upval)
            -- types: a1_2: string
            return Object.keys(
                getDeepValue(a1, string.format("%s.recommendations.bySource.%s", keyPath, a1_2 or ""))
                    or {}
            )
        end
    end
end