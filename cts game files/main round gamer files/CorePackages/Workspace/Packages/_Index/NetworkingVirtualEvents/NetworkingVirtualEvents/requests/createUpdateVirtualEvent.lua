-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingVirtualEvents.NetworkingVirtualEvents.requests.createUpdateVirtualEvent
-- Decompile time: 0.94 ms

local NetworkingVirtualEvents = script:FindFirstAncestor("NetworkingVirtualEvents")
local Http = require(NetworkingVirtualEvents.Parent.Http)

require(NetworkingVirtualEvents.types)

return function(a1) -- Line: 6; upvalues: Http (val)
    return (a1.POST(
        script.Name,
        function(a1, a2, a3) -- Line: 9; upvalues: Http (upval); types: a2: string
            local eventTime = a3.eventTime
            return ((((a1(Http.Url.APIS_URL):path("virtual-events")):path("v1")):path("virtual-events")):id(a2)):body({
                title = a3.title,
                description = a3.description,
                eventTime = if not eventTime then
                    nil
                else
                    {
                        startTime = eventTime.startTime:ToIsoDate(),
                        endTime = eventTime.endTime:ToIsoDate(),
                    },
                universeId = a3.universeId,
            })
        end
    ))
end