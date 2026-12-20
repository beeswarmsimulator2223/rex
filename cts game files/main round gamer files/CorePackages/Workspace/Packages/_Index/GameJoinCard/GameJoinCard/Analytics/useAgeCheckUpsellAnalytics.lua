-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Analytics.useAgeCheckUpsellAnalytics
-- Decompile time: 1.56 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local dependencyArray = require(Parent.RoactUtils).Hooks.dependencyArray
local GameJoinCardButtonAction = (require(script.Parent.AnalyticsConstants)).GameJoinCardButtonAction
local useGameJoinCardAnalytics = require(script.Parent.useGameJoinCardAnalytics)

return {
    useAgeCheckCompletionLogger = function(a1) -- Line: 46; upvalues: React (val), useGameJoinCardAnalytics (val); types: a1: string
        local u2 = if a1 == "" then nil else a1
        return React.useCallback(
            function(a1) -- Line: 50; upvalues: useGameJoinCardAnalytics (upval), u2 (val)
                useGameJoinCardAnalytics.logJoinCardAgeCheckVerificationOutcome({universeId = u2, outcome = a1})
            end,
            {u2}
        )
    end,
    useAgeCheckPressLogger = function(a1)
        -- Line: 58
        -- upvalues: React (val), useGameJoinCardAnalytics (val), GameJoinCardButtonAction (val), dependencyArray (val)
        -- types: a1: table
        local userId = a1.userId
        local absolutePosition = a1.absolutePosition
        local joinGameCardId = a1.joinGameCardId
        local joinAgeCheckUpsellFlow = a1.joinAgeCheckUpsellFlow
        local universeId = if a1.universeId == "" then nil else a1.universeId

        return React.useCallback(
            function()
                -- Line: 65
                -- upvalues: useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval), userId (val)
                -- upvalues: universeId (val), absolutePosition (val), joinGameCardId (val)
                -- upvalues: joinAgeCheckUpsellFlow (val)
                useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
                    GameJoinCardButtonAction.AgeCheckUnlock,
                    {
                        friendId = userId,
                        universeId = universeId,
                        absolutePosition = absolutePosition,
                        joinGameCardId = joinGameCardId,
                    }
                )

                joinAgeCheckUpsellFlow()
            end,
            dependencyArray(userId, universeId, absolutePosition, joinGameCardId, joinAgeCheckUpsellFlow)
        )
    end,
}