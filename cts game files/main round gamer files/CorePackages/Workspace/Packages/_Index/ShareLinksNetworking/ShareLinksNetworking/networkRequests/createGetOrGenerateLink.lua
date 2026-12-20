-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ShareLinksNetworking.ShareLinksNetworking.networkRequests.createGetOrGenerateLink
-- Decompile time: 1.32 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local API_URL = require(Parent_2.API_URL)

require(Parent_2.networkingShareLinkTypes)

local tutils = require(Parent.tutils)
local HttpService = game:GetService("HttpService")

return function(a1) -- Line: 10; upvalues: tutils (val), API_URL (val), HttpService (val)
    local v1 = a1.roduxNetworking.POST(
        "get-or-create-link",
        function(a1, a2) -- Line: 15; upvalues: tutils (upval), API_URL (upval), HttpService (upval)
            local v1 = tutils.deepCopy(a2)
            v1.linkType = nil

            return (((a1(API_URL):path("sharelinks")):path("v1")):path("get-or-create-link")):body({
                linkType = a2.linkType,
                data = if next(v1) == nil then nil else HttpService:JSONEncode(v1),
            })
        end
    )

    if a1.useMockedResponse then
        v1.Mock.clear()

        v1.Mock.reply(function() -- Line: 28
            return {responseBody = {linkId = "42685"}}
        end)
    end

    return v1
end