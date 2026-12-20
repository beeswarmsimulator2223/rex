-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Selectors.getSortedByRankRecommendationIds
-- Decompile time: 1.12 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent

require(Parent_2.roduxFriendsTypes)

local selectRecommendationsForUserId = require(script.Parent.selectRecommendationsForUserId)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local Array = LuauPolyfill.Array

local function u17(a1, a2) -- Line: 13
    return (a1.rank or 0) - (a2.rank or 0)
end

return function(a1) -- Line: 19; upvalues: selectRecommendationsForUserId (val), Array (val), Object (val), u17 (val)
    return function(a1_2)
        -- Line: 20
        -- upvalues: selectRecommendationsForUserId (upval), a1 (val), Array (upval), Object (upval), u17 (upval)
        return function(a1_3, a2)
            -- Line: 21
            -- upvalues: selectRecommendationsForUserId (upval), a1 (upval), a1_2 (val), Array (upval), Object (upval)
            -- upvalues: u17 (upval)
            -- types: a1_3: string, a2: table?
            return Array.map(
                Array.sort(Object.values((selectRecommendationsForUserId(a1)(a1_2)(a1_3, a2))), u17),
                function(a1) -- Line: 30
                    return a1.id
                end
            )
        end
    end
end