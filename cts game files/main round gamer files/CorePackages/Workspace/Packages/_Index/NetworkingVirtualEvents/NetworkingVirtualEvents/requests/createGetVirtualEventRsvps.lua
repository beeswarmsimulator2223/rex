-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingVirtualEvents.NetworkingVirtualEvents.requests.createGetVirtualEventRsvps
-- Decompile time: 0.98 ms

local NetworkingVirtualEvents = script:FindFirstAncestor("NetworkingVirtualEvents")
local Http = require(NetworkingVirtualEvents.Parent.Http)

return function(a1) -- Line: 11; upvalues: Http (val)
    return (a1.GET(
        script.Name,
        function(a1, a2, a3) -- Line: 14; upvalues: Http (upval); types: a2: string, a3: table?
            local v1 = ((((a1(Http.Url.APIS_URL):path("virtual-events")):path("v1")):path("virtual-events")):id(a2)):path("rsvps")

            if a3 then
                v1 = v1:queryArgs(a3)
            end

            return v1
        end
    ))
end