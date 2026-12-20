-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.makeAXResponseHandler
-- Decompile time: 2.04 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local sendAXStat = AvatarExperienceAnalytics.sendAXStat
local AnalyticsService = AvatarExperienceAnalytics.AnalyticsService

require(Parent.LuauPolyfill)

local FFlagAXSendModelMismatchCounter = require(AvatarExperienceCatalog.Flags.FFlagAXSendModelMismatchCounter)

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: sendAXStat (val), FFlagAXSendModelMismatchCounter (val), AnalyticsService (val)
    -- types: a2: function, a3: table?
    local latencyCounter = if not a3 then nil else a3.latencyCounter
    local modelMismatchCounter = if not a3 then nil else a3.modelMismatchCounter
    local u12 = if not latencyCounter then nil else os.clock()

    return (a1:andThen(function(a1)
        -- Line: 23
        -- upvalues: latencyCounter (val), u12 (val), sendAXStat (upval), a2 (val)
        -- upvalues: FFlagAXSendModelMismatchCounter (upval), modelMismatchCounter (val), AnalyticsService (upval)
        local v1, v2

        if latencyCounter and u12 then
            v2 = (os.clock() - u12) * 1000
            sendAXStat({statName = latencyCounter, deltaMs = v2})
        end

        v1, v2 = a2(if not a1 then nil else a1.responseBody)

        if v2 then
            if FFlagAXSendModelMismatchCounter and modelMismatchCounter then
                AnalyticsService.EventStream:sendEventDeferred(
                    modelMismatchCounter,
                    "marketplaceModelMismatchMetric",
                    {}
                )
            end

            warn(v2)
        end

        return v1
    end))
end