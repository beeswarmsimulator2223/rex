-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.SduiEventDetailsPage.getEventDetailsUrl
-- Decompile time: 2.88 ms

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = (require(Parent.Http)).Url
local SduiCapabilities = require(Parent.SduiSharedUtilities).SduiCapabilities
local FFlagSduiCapabilityBindings = require(Parent.SharedFlags).FFlagSduiCapabilityBindings
local u25 = UrlBuilder.new({path = "virtual-events/v1beta1/event-details-page", base = Url.APIS_URL})

return function(a1)
    -- Line: 14
    -- upvalues: FFlagSduiCapabilityBindings (val), Parent (val), SduiCapabilities (val), UrlBuilder (val), u25 (val)
    -- types: a1: string
    local v1 = {eventId = a1}

    if FFlagSduiCapabilityBindings then
        require(Parent.ServiceContractsProto)

        SduiCapabilities.addToQueryParams(
            v1,
            {"CAPABILITY_SUPPORTS_EVENT_RSVP_FACE_PILE"}
        )
    end

    return UrlBuilder.addQueryString(u25(), v1)
end