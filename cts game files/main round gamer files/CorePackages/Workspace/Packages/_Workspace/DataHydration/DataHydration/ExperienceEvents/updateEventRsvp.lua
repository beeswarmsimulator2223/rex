-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceEvents.updateEventRsvp
-- Decompile time: 2.42 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local ExperienceEventsUrlBuilder = require(script.Parent.ExperienceEventsUrlBuilder)

return function(a1, a2)
    -- Line: 13
    -- upvalues: getLocalPlayerUserId (val), Promise (val), ExperienceEventsUrlBuilder (val), HttpRequest (val)
    -- upvalues: HttpService (val)
    -- types: a1: string, a2: string
    local v1 = getLocalPlayerUserId()

    if v1 and not (v1 <= 0) then
        return HttpRequest.config({
            requestFunction = function(a1, a2, a3) -- Line: 25; upvalues: HttpRequest (upval); types: a1: string, a2: string
                return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
            end,
        })(
            ExperienceEventsUrlBuilder.buildRsvpUpdateUrl((tostring(a1))),
            "POST",
            {postBody = HttpService:JSONEncode({rsvpStatus = a2})}
        )
    end

    return Promise.reject({
        ClientError = "Missing or invalid local player ID",
        message = "Cannot RSVP to event: missing or invalid local player ID",
    })
end