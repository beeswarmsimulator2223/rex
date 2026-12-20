-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceEvents.ExperienceEventsUrlBuilder
-- Decompile time: 1.40 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = Http.Url
local v1 = UrlBuilder.new({path = "virtual-events/v1/virtual-events/rsvps", base = Url.APIS_URL})

return {
    buildRsvpUpdateUrl = function(a1) -- Line: 14; upvalues: UrlBuilder (val), Url (val); types: a1: string
        return UrlBuilder.new({path = "virtual-events/v1/virtual-events/{id}/rsvps", base = Url.APIS_URL})({id = a1})
    end,
    RSVP_UPDATE_URL = v1,
}