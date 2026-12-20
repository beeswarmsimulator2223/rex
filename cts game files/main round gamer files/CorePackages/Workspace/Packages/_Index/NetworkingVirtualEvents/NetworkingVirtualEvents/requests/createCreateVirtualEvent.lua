-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingVirtualEvents.NetworkingVirtualEvents.requests.createCreateVirtualEvent
-- Decompile time: 1.10 ms

local NetworkingVirtualEvents = script:FindFirstAncestor("NetworkingVirtualEvents")
local Http = require(NetworkingVirtualEvents.Parent.Http)

require(NetworkingVirtualEvents.types)

return function(a1) -- Line: 6; upvalues: Http (val)
    return (a1.POST(
        script.Name,
        function(a1, a2) -- Line: 9; upvalues: Http (upval)
            return ((((a1(Http.Url.APIS_URL):path("virtual-events")):path("v1")):path("virtual-events")):path("create")):body({
                title = a2.title,
                description = a2.description,
                eventTime = {
                    startTime = a2.eventTime.startTime:ToIsoDate(),
                    endTime = a2.eventTime.endTime:ToIsoDate(),
                },
                universeId = a2.universeId,
            })
        end
    ))
end