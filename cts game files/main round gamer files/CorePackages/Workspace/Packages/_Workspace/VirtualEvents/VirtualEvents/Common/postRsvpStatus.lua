-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.postRsvpStatus
-- Decompile time: 2.43 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local HttpService = game:GetService("HttpService")
local Parent = VirtualEvents.Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2, a3) -- Line: 8; upvalues: UrlBuilder (val), HttpService (val)
    local v1 = UrlBuilder.fromString("apis:virtual-events/v1/virtual-events/{id}/rsvps")
    local v2 = HttpService:JSONEncode({rsvpStatus = a3})

    return (a1(
        v1({id = a2}),
        "POST",
        {postBody = v2}
    )):andThen(function(a1) -- Line: 17
        return a1.responseBody
    end)
end