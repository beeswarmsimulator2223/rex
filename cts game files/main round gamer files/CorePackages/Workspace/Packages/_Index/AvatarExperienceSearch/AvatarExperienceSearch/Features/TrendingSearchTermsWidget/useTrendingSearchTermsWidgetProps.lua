-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.TrendingSearchTermsWidget.useTrendingSearchTermsWidgetProps
-- Decompile time: 3.09 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent
local React = require(Parent.React)

require(Parent.Foundation)

local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface
local FFlagAXSearchTrendingChipLogging = AvatarExperienceFlags.FFlagAXSearchTrendingChipLogging
local useTrendingSearchQueries = require(script.Parent.useTrendingSearchQueries)

return function(a1)
    -- Line: 31
    -- upvalues: useTrendingSearchQueries (val), FFlagAXSearchTrendingChipLogging (val), React (val)
    -- upvalues: sendUnifiedEventLog (val), UnifiedEventLogEnums (val), UnifiedLoggingSurface (val), HttpService (val)
    -- types: a1: table
    local v1, v2
    local u2 = useTrendingSearchQueries()

    if FFlagAXSearchTrendingChipLogging then
        local v3 = {u2}
        React.useEffect(
            function()
                -- Line: 38
                -- upvalues: u2 (val), sendUnifiedEventLog (upval), UnifiedEventLogEnums (upval)
                -- upvalues: UnifiedLoggingSurface (upval), HttpService (upval)
                for i, j in u2 do
                    sendUnifiedEventLog({
                        elementName = "TRENDING_SEARCH_CHIP",
                        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION,
                        surface = UnifiedLoggingSurface.SEARCH_LANDING_PAGE,
                        elementMetadata = HttpService:JSONEncode({keyword = j, rank = tostring(i)}),
                    })
                end
            end,
            v3
        )
    end

    if not FFlagAXSearchTrendingChipLogging then
        local useMemo_2 = React.useMemo
        v2 = {u2, a1.onSubmitSearch}
        v1 = useMemo_2(
            function() -- Line: 81; upvalues: u2 (val), a1 (val)
                local v1
                local v2 = {}

                for i, j in u2 do
                    v1 = {
                        text = j,
                        onActivated = function() -- Line: 86; upvalues: a1 (upval), j (val)
                            a1.onSubmitSearch(j)
                        end,
                    }
                    v2[i] = v1
                end

                return v2
            end,
            v2
        )
    else
        local useCallback = React.useCallback
        v2 = {a1.onSubmitSearch}
        local u18 = useCallback(
            function(a1_2, a2)
                -- Line: 55
                -- upvalues: sendUnifiedEventLog (upval), UnifiedEventLogEnums (upval), UnifiedLoggingSurface (upval)
                -- upvalues: HttpService (upval), a1 (val)
                -- types: a1_2: string, a2: number
                sendUnifiedEventLog({
                    elementName = "TRENDING_SEARCH_CHIP",
                    action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                    surface = UnifiedLoggingSurface.SEARCH_LANDING_PAGE,
                    elementMetadata = HttpService:JSONEncode({keyword = a1_2, rank = tostring(a2)}),
                })

                a1.onSubmitSearch(a1_2)
            end,
            v2
        )
        local v4 = {u2, u18}
        v1 = React.useMemo(
            function() -- Line: 68; upvalues: u2 (val), u18 (val)
                local v1
                local v2 = {}

                for i, j in u2 do
                    v1 = {
                        text = j,
                        onActivated = function() -- Line: 73; upvalues: u18 (upval), j (val), i (val)
                            u18(j, i)
                        end,
                    }
                    v2[i] = v1
                end

                return v2
            end,
            v4
        )
    end

    return {chips = v1}
end