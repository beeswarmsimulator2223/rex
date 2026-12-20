-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Selectors.selectRecommendationsForUserId
-- Decompile time: 0.85 ms

local Parent = script.Parent.Parent
local getDeepValue = require(Parent.getDeepValue)

require(Parent.roduxFriendsTypes)

local filterByKeys = require(script.Parent.filterByKeys)

return function(a1) -- Line: 10; upvalues: getDeepValue (val), filterByKeys (val)
    local keyPath = a1.keyPath
    return function(a1) -- Line: 12; upvalues: getDeepValue (upval), keyPath (val), filterByKeys (upval)
        return function(a1_2, a2)
            -- Line: 13
            -- upvalues: getDeepValue (upval), a1 (val), keyPath (upval), filterByKeys (upval)
            -- types: a1_2: string, a2: table?
            local v1 = getDeepValue(a1, string.format("%s.recommendations.byUserId.%s", keyPath, a1_2 or ""))
                or {}

            if a2 then
                return (filterByKeys(a2, v1))
            end

            return v1
        end
    end
end