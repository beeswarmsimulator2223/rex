-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Selectors.getSortedByRankRecommendations
-- Decompile time: 1.05 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local llama = require(Parent.llama)

require(Parent_2.roduxFriendsTypes)

local getDeepValue = require(Parent_2.getDeepValue)

local function u13(a1, a2) -- Line: 10
    return a1.rank < a2.rank
end

return function(a1) -- Line: 18; upvalues: getDeepValue (val), llama (val), u13 (val)
    local keyPath = a1.keyPath
    return function(a1, a2) -- Line: 20; upvalues: getDeepValue (upval), keyPath (val), llama (upval), u13 (upval)
        return llama.List.sort(
            llama.Dictionary.values(
                getDeepValue(a1, string.format("%s.recommendations.byUserId.%s", keyPath, a2))
                    or {}
            ),
            u13
        )
    end
end