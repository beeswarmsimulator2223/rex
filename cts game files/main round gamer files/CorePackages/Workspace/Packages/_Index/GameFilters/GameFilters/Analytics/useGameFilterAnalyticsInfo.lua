-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Analytics.useGameFilterAnalyticsInfo
-- Decompile time: 0.99 ms

local Parent = script:FindFirstAncestor("GameFilters").Parent
require(Parent.DiscoveryTypes)

local React = require(Parent.React)
local TopicInfosReducer = require(Parent.TopicInfosRodux).TopicInfosReducer
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function(a1, a2)
    -- Line: 10
    -- upvalues: useSelector (val), TopicInfosReducer (val), React (val)
    -- types: a1: string, a2: number
    local u4 = useSelector(function(a1_2) -- Line: 11; upvalues: TopicInfosReducer (upval), a1 (val)
        return a1_2.Personalization[TopicInfosReducer.key][a1]
    end)
    return React.useMemo(
        function() -- Line: 15; upvalues: u4 (val), a2 (val)
            if u4 then
                return {
                    gameSetTypeId = u4.gameSetTypeId,
                    gameSetTargetId = u4.gameSetTargetId,
                    sortPos = a2,
                }
            end

            return {}
        end,
        {u4, a2}
    )
end