-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Badges.requestRemoveBadge
-- Decompile time: 1.26 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpRequest = require(Parent.HttpRequest)
local HttpService = game:GetService("HttpService")
local BadgesUrlBuilder = require(script.Parent.BadgesUrlBuilder)

return function(a1)
    -- Line: 10
    -- upvalues: BadgesUrlBuilder (val), HttpRequest (val), HttpService (val)
    -- types: a1: string
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 14; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
    })(
        BadgesUrlBuilder.buildBadgeRemoveUrl(a1),
        "DELETE",
        {postBody = HttpService:JSONEncode({})}
    )
end