-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useLuckyRecommendation
-- Decompile time: 3.23 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetLuckyRecommendationStore = require(SquadsCore.Stores.GetLuckyRecommendationStore)

return function() -- Line: 9; upvalues: GetLuckyRecommendationStore (val), React (val), Signals (val)
    local u2 = GetLuckyRecommendationStore(false)
    local v1, u7 = React.useState(function() -- Line: 12; upvalues: u2 (val)
        return u2.getState(false)
    end)
    local useLayoutEffect = React.useLayoutEffect
    local v2 = {u2.getState}

    useLayoutEffect(
        function() -- Line: 16; upvalues: Signals (upval), u7 (val), u2 (val)
            return Signals.createEffect(function(a1) -- Line: 17; upvalues: u7 (upval), u2 (upval)
                u7(u2.getState(a1))
            end)
        end,
        v2
    )

    local useMemo = React.useMemo
    v2 = {u2.startRoll, u2.endRoll, u2.cancelFetch}

    return {
        state = v1,
        actions = useMemo(
            function() -- Line: 22; upvalues: u2 (val)
                return {
                    startRoll = u2.startRoll,
                    endRoll = u2.endRoll,
                    cancelFetch = u2.cancelFetch,
                }
            end,
            v2
        ),
    }
end