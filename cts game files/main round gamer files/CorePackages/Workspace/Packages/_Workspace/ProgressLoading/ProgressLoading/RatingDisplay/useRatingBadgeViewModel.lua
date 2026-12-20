-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.RatingDisplay.useRatingBadgeViewModel
-- Decompile time: 4.00 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local LoadingScreenTelemetry = require(ProgressLoading.LoadingScreenTelemetry)

require(script.Parent.RatingBadgeView)

local getRatingBadgeContent = require(script.Parent.getRatingBadgeContent)
require(script.Parent.RatingDisplayTypes)

local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 22
    -- upvalues: SignalsReact (val), useLocalization (val), React (val), getRatingBadgeContent (val)
    -- upvalues: LoadingScreenTelemetry (val)
    local u4 = SignalsReact.useSignalState(a1.getDisplayRating)
    local separator = useLocalization({separator = "Feature.GameDetails.Label.FriendsSeparator"}).separator
    local v1 = {u4, separator}
    local v2 = {a1}

    return {
        content = React.useMemo(
            function() -- Line: 26; upvalues: getRatingBadgeContent (upval), u4 (val), separator (val)
                return getRatingBadgeContent(u4, separator)
            end,
            v1
        ),
        onPresented = React.useCallback(
            function(a1_2) -- Line: 29; upvalues: LoadingScreenTelemetry (upval), a1 (val)
                if a1_2 ~= "Success" then
                    LoadingScreenTelemetry.countRatingBadgeIconNotLoaded(a1_2)
                end

                a1.reportPresented()
            end,
            v2
        ),
    }
end