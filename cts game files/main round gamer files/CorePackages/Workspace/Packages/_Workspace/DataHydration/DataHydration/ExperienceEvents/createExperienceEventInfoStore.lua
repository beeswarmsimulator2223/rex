-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceEvents.createExperienceEventInfoStore
-- Decompile time: 5.39 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)

local ExperienceEventTypes = require(script.Parent.ExperienceEventTypes)
local ExperienceEventDerivedFields = require(script.Parent.ExperienceEventDerivedFields)
local ExperienceEventsUrlBuilder = require(script.Parent.ExperienceEventsUrlBuilder)
local createDataResolver = require(DataHydration.createDataResolver)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local logResponseError = DiscoveryUtils.logResponseError
local updateEventRsvp = require(script.Parent.updateEventRsvp)

return function()
    -- Line: 26
    -- upvalues: createDataCache (val), createDataResolver (val), Promise (val), ExperienceEventDerivedFields (val)
    -- upvalues: ExperienceEventTypes (val), updateEventRsvp (val), logResponseError (val)
    -- upvalues: ExperienceEventsUrlBuilder (val), DiscoveryEventErrorLogger (val)
    local u1 = createDataCache()
    local u5 = createDataResolver({
        supportsMultiGet = false,
        cache = u1,
        fetchFn = function(a1) -- Line: 31; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
    })

    return {
        getExperienceEventInfo = u5.getCachedItem,
        getExperienceEventInfos = u5.getCachedItems,
        updateExperienceEventInfo = u1.updateItem,
        updateExperienceEventInfos = function(a1) -- Line: 40; upvalues: ExperienceEventDerivedFields (upval), u1 (val); types: a1: table
            for i, j in a1 do
                a1[i] = (ExperienceEventDerivedFields.enrichWithTimestamps(j))
            end

            u1.updateItems(a1)
        end,
        calculateDerivedField = ExperienceEventDerivedFields.calculateDerivedField,
        patchRsvpStatus = function(a1, a2)
            -- Line: 47
            -- upvalues: u5 (val), ExperienceEventTypes (upval), updateEventRsvp (upval), u1 (val)
            -- upvalues: logResponseError (upval), ExperienceEventsUrlBuilder (upval), DiscoveryEventErrorLogger (upval)
            -- types: a1: string, a2: boolean
            local u7 = u5.getCachedItem(a1).data()
            local Going = if not a2 then
                ExperienceEventTypes.EventRsvpTypes.NotGoing
            else
                ExperienceEventTypes.EventRsvpTypes.Going

            return (((updateEventRsvp(a1, Going)):andThen(function(a1_2)
                -- Line: 56
                -- upvalues: u7 (val), a2 (val), u1 (upval), a1 (val)
                if u7 then
                    local v1 = {
                        id = u7.id,
                        title = u7.title,
                        subtitle = u7.subtitle,
                        eventStart = u7.eventStart,
                        eventEnd = u7.eventEnd,
                        userRsvp = a2,
                        mediaAssetId = u7.mediaAssetId,
                        description = u7.description,
                        rsvpCount = (u7.rsvpCount or 0) + (if not a2 then -1 else 1),
                    }
                    u1.updateItem(a1, v1)
                end

                return a1_2 and a1_2.responseBody
            end)):catch(function(a1_2)
                -- Line: 74
                -- upvalues: u7 (val), u1 (upval), a1 (val), logResponseError (upval)
                -- upvalues: ExperienceEventsUrlBuilder (upval), DiscoveryEventErrorLogger (upval), a2 (val)
                if u7 then
                    u1.updateItem(a1, u7)
                end

                local StatusCode = if type(a1_2) ~= "table" then
                    nil
                else
                    if not a1_2.StatusCode then nil else a1_2.StatusCode
                local StatusMessage = if type(a1_2) ~= "table" then
                    if type(a1_2) ~= "string" then nil else a1_2
                else
                    if not a1_2.StatusMessage then
                        if type(a1_2) ~= "string" then nil else a1_2
                    else
                        a1_2.StatusMessage

                logResponseError(
                    ExperienceEventsUrlBuilder.RSVP_UPDATE_URL,
                    {StatusCode = StatusCode}
                )

                DiscoveryEventErrorLogger.reportError(
                    "patchRsvpStatus",
                    "Error updating event RSVP",
                    {
                        eventId = a1,
                        isRsvpGoing = a2,
                        statusCode = StatusCode,
                        statusMessage = StatusMessage,
                    }
                )
            end))
        end,
        clear = u5.clear,
        dispose = u5.dispose,
    }
end