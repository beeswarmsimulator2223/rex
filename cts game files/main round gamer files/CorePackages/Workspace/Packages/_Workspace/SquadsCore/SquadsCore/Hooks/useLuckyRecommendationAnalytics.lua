-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useLuckyRecommendationAnalytics
-- Decompile time: 2.51 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local GetLuckyRecommendationStore = require(SquadsCore.Stores.GetLuckyRecommendationStore)

return function(a1)
    -- Line: 12
    -- upvalues: GetLuckyRecommendationStore (val), React (val), SquadExternalContractContext (val)
    -- upvalues: useLocalUserId (val), Cryo (val)
    -- types: a1: string
    local u3 = GetLuckyRecommendationStore(false)
    local u7 = React.useContext(SquadExternalContractContext)
    local u12 = tonumber((useLocalUserId())) or 0

    return (React.useMemo(
        function() -- Line: 18; upvalues: u3 (val), a1 (val), u12 (val), Cryo (upval), u7 (val)
            return {
                fire = function(a1_2, a2)
                    -- Line: 20
                    -- upvalues: u3 (upval), a1 (upval), u12 (upval), Cryo (upval), u7 (upval)
                    -- types: a1_2: string, a2: table?
                    local v1 = u3.getAnalyticsContext()
                    local v2 = {
                        luckyRecommendationSessionId = a1,
                        localUserId = u12,
                        pickRequestId = v1.pickRequestId,
                        revealType = v1.revealType,
                        clientTimestamp = os.time(),
                    }

                    if a2 then
                        v2 = Cryo.Dictionary.join(v2, a2)
                    end

                    u7.fireSquadAnalytics(a1_2, v2)
                end,
                getContext = function() -- Line: 34; upvalues: u3 (upval)
                    return u3.getAnalyticsContext()
                end,
            }
        end,
        {a1, u12, u3.getAnalyticsContext, u7.fireSquadAnalytics}
    ))
end