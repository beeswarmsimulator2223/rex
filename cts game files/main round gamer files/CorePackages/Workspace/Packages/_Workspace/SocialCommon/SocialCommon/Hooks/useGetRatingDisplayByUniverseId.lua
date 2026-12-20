-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Hooks.useGetRatingDisplayByUniverseId
-- Decompile time: 2.20 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.DataHydration.DataHydrationTypes)

local ExperienceGuidelines = require(Parent.DataHydration.ExperienceGuidelines)
local FFlagExperienceGuidelinesRatingDisplayStore = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local u33 = {data = Signals.createSignal(nil), status = Signals.createSignal("Ready")}

return function(a1)
    -- Line: 26
    -- upvalues: React (val), FFlagExperienceGuidelinesRatingDisplayStore (val), u33 (val), ExperienceGuidelines (val)
    -- upvalues: SignalsReact (val)
    local u4 = if a1 == nil then nil else tonumber(a1)
    local v1 = {u4}
    local v2 = React.useMemo(
        function()
            -- Line: 30
            -- upvalues: FFlagExperienceGuidelinesRatingDisplayStore (upval), u4 (val), u33 (upval)
            -- upvalues: ExperienceGuidelines (upval)
            if FFlagExperienceGuidelinesRatingDisplayStore and u4 ~= nil then
                return ExperienceGuidelines.getExperienceGuidelinesStore().getAndFetchRatingDisplay(u4)
            end

            return u33
        end,
        v1
    )
    local v3 = SignalsReact.useSignalState(v2.data)
    v1 = SignalsReact.useSignalState(v2.status)
    local displayRating = if not v3 then nil else v3.displayRating

    if displayRating and displayRating.sourceType ~= "RATING_SOURCE_TYPE_RA" then
        displayRating = nil
    end

    return displayRating, v1
end