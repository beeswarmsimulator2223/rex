-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.fetchEventThumbnail
-- Decompile time: 6.70 ms

local Parent = (script:FindFirstAncestor("VirtualEvents")).Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2, a3) -- Line: 5; upvalues: UrlBuilder (val); types: a3: string?
    return (a1(
        UrlBuilder.fromString("apis:virtual-events/v1/virtual-events/{id}")({id = a2}),
        "GET"
    )):andThen(
        function(a1) -- Line: 8; upvalues: a3 (val)
            local mediaId = a1.responseBody
                and a1.responseBody.thumbnails
                    and a1.responseBody.thumbnails[1]
                        and a1.responseBody.thumbnails[1].mediaId
                or nil

            if mediaId then
                return "rbxassetid://" .. mediaId
            end

            return a3
        end,
        function() -- Line: 20; upvalues: a3 (val)
            return a3
        end
    )
end