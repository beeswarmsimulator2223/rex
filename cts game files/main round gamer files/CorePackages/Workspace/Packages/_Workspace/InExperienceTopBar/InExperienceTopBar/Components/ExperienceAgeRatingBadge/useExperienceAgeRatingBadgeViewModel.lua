-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceTopBar.InExperienceTopBar.Components.ExperienceAgeRatingBadge.useExperienceAgeRatingBadgeViewModel
-- Decompile time: 3.05 ms

local Parent = script:FindFirstAncestor("InExperienceTopBar").Parent
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.ExperienceAgeRatingBadgeView)

local DataStatus = DataHydration.DataStatus

return function(a1)
    -- Line: 20
    -- upvalues: React (val), Signals (val), DataHydration (val), DataStatus (val), SignalsReact (val)
    -- types: a1: table
    local universeId = a1.universeId
    local v1 = {universeId}
    local v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 23
                -- upvalues: Signals (upval), DataHydration (upval), universeId (val), DataStatus (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 24
                    -- upvalues: DataHydration (upval), universeId (upval), DataStatus (upval)
                    local v1 = DataHydration.Game.getAgeRecommendationStore(a1).getAndFetchAgeRecommendation(universeId)
                    local v2 = v1.status(a1)

                    if v2 == DataStatus.Failed then
                        return "12+"
                    end

                    if v2 == DataStatus.NotReady then
                        return nil
                    end

                    local v3 = v1.data(a1)

                    return v3 and v3.minimumAgeDisplay or "12+"
                end)
            end,
            v1
        ))
    )

    if v2 == nil then
        return nil
    end

    return {
        text = v2,
        layoutOrder = a1.layoutOrder,
        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
        onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
    }
end