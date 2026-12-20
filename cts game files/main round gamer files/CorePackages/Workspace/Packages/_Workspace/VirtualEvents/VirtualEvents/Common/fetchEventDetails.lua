-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.fetchEventDetails
-- Decompile time: 0.94 ms

local Parent = (script:FindFirstAncestor("VirtualEvents")).Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2) -- Line: 5; upvalues: UrlBuilder (val)
    return (a1(
        UrlBuilder.fromString("apis:virtual-events/v1/virtual-events/{id}")({id = a2}),
        "GET"
    )):andThen(function(a1) -- Line: 8
        return a1.responseBody
    end)
end