-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingVirtualEvents.NetworkingVirtualEvents.requests.createGetActiveVirtualEvents
-- Decompile time: 1.20 ms

local NetworkingVirtualEvents = script:FindFirstAncestor("NetworkingVirtualEvents")
local Http = require(NetworkingVirtualEvents.Parent.Http)

return function(a1) -- Line: 12; upvalues: Http (val)
    return (a1.GET(
        script.Name,
        function(a1, a2) -- Line: 13; upvalues: Http (upval); types: a2: table?
            local v1 = (((a1(Http.Url.APIS_URL):path("virtual-events")):path("v1")):path("virtual-events")):path("active")

            if a2 then
                v1 = v1:queryArgs(a2)
            end

            return v1
        end
    ))
end