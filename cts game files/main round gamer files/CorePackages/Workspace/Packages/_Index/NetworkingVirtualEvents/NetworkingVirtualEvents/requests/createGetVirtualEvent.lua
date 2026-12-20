-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingVirtualEvents.NetworkingVirtualEvents.requests.createGetVirtualEvent
-- Decompile time: 0.91 ms

local NetworkingVirtualEvents = script:FindFirstAncestor("NetworkingVirtualEvents")
local Http = require(NetworkingVirtualEvents.Parent.Http)

return function(a1) -- Line: 5; upvalues: Http (val)
    return (a1.GET(
        script.Name,
        function(a1, a2) -- Line: 6; upvalues: Http (upval); types: a2: string
            return (((a1(Http.Url.APIS_URL):path("virtual-events")):path("v1")):path("virtual-events")):id(a2)
        end
    ))
end