-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceEvents.ExperienceEventDerivedFields
-- Decompile time: 8.69 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("DataHydration").Parent

require(Parent.Signals)

local createCurrentTimeSignal = require(Parent.SignalsUtils).createCurrentTimeSignal
local UrlBuilder = (require(Parent.UrlBuilder)).UrlBuilder
local ExperienceEventTypes = require(script.Parent.ExperienceEventTypes)
local u32 = game:DefineFastInt("EventStatusCheckIntervalSec", 30)

local function parseIsoDateTime(a1) -- Line: 21; types: a1: string?
    if not a1 then
        return nil
    end

    local success, err = pcall(DateTime.fromIsoDate, a1)

    if success and err ~= nil then
        return err
    end

    return nil
end

local function deriveFormattedStartDate(a1, a2) -- Line: 41; upvalues: LocalizationService (val)
    local v1
    local eventStart = a1.eventStart

    if eventStart then
        local success, err = pcall(DateTime.fromIsoDate, eventStart)
        v1 = if not success then nil else if err ~= nil then err else nil
    else
        v1 = nil
    end

    if not v1 then
        return nil
    end

    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local v2 = DateTime.now()
    local v3 = v1:FormatLocalTime(if (v1:ToLocalTime()).Year == (v2:ToLocalTime()).Year then "ddd, MMM DD" else "ll", RobloxLocaleId)
    local v4 = v1:FormatLocalTime("LT", RobloxLocaleId)

    return ((a2:Format("Feature.VirtualEvents.Label.DateAtTime")):gsub("{date}", v3)):gsub("{time}", v4)
end

local EventStatus = ExperienceEventTypes.EventStatus

local function deriveFormattedRelativeTime(a1, a2, a3)
    -- Line: 69
    -- upvalues: createCurrentTimeSignal (val), u32 (val), deriveFormattedStartDate (val)
    local eventStartTimestamp = a1.eventStartTimestamp
    local eventEndTimestamp = a1.eventEndTimestamp

    if not eventStartTimestamp and not eventEndTimestamp then
        return nil
    end

    local v1 = createCurrentTimeSignal(u32)(a2)

    if eventStartTimestamp and v1 < eventStartTimestamp then
        local v2 = eventStartTimestamp - v1

        if v2 >= 604800 then
            return deriveFormattedStartDate(a1, a3)
        end

        local v3 = math.floor(v2 / 86400)

        if v3 >= 2 then
            return (a3:Format("Feature.VirtualEvents.Label.InDays")):gsub("{number}", (tostring(v3)))
        end

        if v3 == 1 then
            return a3:Format("Feature.VirtualEvents.Label.StartsInOneDay")
        end

        local v4 = math.floor(v2 / 3600)

        if v4 >= 2 then
            return (a3:Format("Feature.VirtualEvents.Label.StartsInHours")):gsub("{number}", (tostring(v4)))
        end

        if v4 == 1 then
            return a3:Format("Feature.VirtualEvents.Label.StartsInOneHour")
        end

        local v5 = math.floor(v2 / 60)

        if v5 >= 2 then
            return (a3:Format("Feature.VirtualEvents.Label.StartsInMinutes")):gsub("{number}", (tostring(v5)))
        end

        if v5 == 1 then
            return a3:Format("Feature.VirtualEvents.Label.StartsInOneMin")
        end

        return a3:Format("Feature.VirtualEvents.Label.StartsNow")
    end

    if eventEndTimestamp and eventEndTimestamp <= v1 then
        return a3:Format("Feature.VirtualEvents.Label.Ended")
    end

    return a3:Format("Feature.VirtualEvents.Label.HappeningNow")
end

local function deriveEventStatus(a1, a2)
    -- Line: 122
    -- upvalues: EventStatus (val), createCurrentTimeSignal (val), u32 (val)
    local eventStartTimestamp = a1.eventStartTimestamp

    if not eventStartTimestamp then
        return EventStatus.Upcoming
    end

    local eventEndTimestamp = a1.eventEndTimestamp
    local v1 = createCurrentTimeSignal(u32)(a2)

    if v1 < eventStartTimestamp then
        if eventStartTimestamp - v1 <= 14400 then
            return EventStatus.UpcomingImminent
        end

        return EventStatus.Upcoming
    end

    if eventEndTimestamp and eventEndTimestamp <= v1 then
        return EventStatus.Elapsed
    end

    if eventEndTimestamp and eventEndTimestamp - v1 <= 14400 then
        return EventStatus.ElapsedImminent
    end

    return EventStatus.Ongoing
end

local function deriveIsActive(a1, a2) -- Line: 145; upvalues: deriveEventStatus (val), EventStatus (val)
    local v1 = deriveEventStatus(a1, a2)
    local v2 = true

    if v1 ~= EventStatus.Ongoing then
        v2 = v1 == EventStatus.ElapsedImminent
    end

    return v2
end

local function deriveShareUrl(a1) -- Line: 150; upvalues: UrlBuilder (val)
    local id = a1.id

    if not id then
        return nil
    end

    return UrlBuilder.virtualevents.appsflyer({eventId = tostring(id)})
end

return {
    enrichWithTimestamps = function(a1) -- Line: 32
        local v1, v2
        local eventStart = a1.eventStart

        if eventStart then
            local success, err = pcall(DateTime.fromIsoDate, eventStart)
            v1 = if not success then nil else if err ~= nil then err else nil
        else
            v1 = nil
        end

        local eventEnd = a1.eventEnd

        if eventEnd then
            local success_2, err_2 = pcall(DateTime.fromIsoDate, eventEnd)
            v2 = if not success_2 then nil else if err_2 ~= nil then err_2 else nil
        else
            v2 = nil
        end

        a1.eventStartTimestamp = if not v1 then nil else v1.UnixTimestamp
        a1.eventEndTimestamp = if not v2 then nil else v2.UnixTimestamp

        return a1
    end,
    calculateDerivedField = function(a1, a2, a3, a4)
        -- Line: 159
        -- upvalues: deriveFormattedStartDate (val), deriveEventStatus (val), EventStatus (val)
        -- upvalues: deriveFormattedRelativeTime (val), deriveShareUrl (val)
        -- types: a1: string
        if not a2 then
            return nil
        end

        if a1 == "formattedStartDate" then
            return deriveFormattedStartDate(a2, a4)
        end

        if a1 == "eventStatus" then
            return (deriveEventStatus(a2, a3))
        end

        if a1 == "isActive" then
            local v1 = deriveEventStatus(a2, a3)
            local v2 = true

            if v1 ~= EventStatus.Ongoing then
                v2 = v1 == EventStatus.ElapsedImminent
            end

            return v2
        end

        if a1 == "formattedRelativeTime" then
            return deriveFormattedRelativeTime(a2, a3, a4)
        end

        if a1 == "shareUrl" then
            return deriveShareUrl(a2)
        end

        return nil
    end,
}