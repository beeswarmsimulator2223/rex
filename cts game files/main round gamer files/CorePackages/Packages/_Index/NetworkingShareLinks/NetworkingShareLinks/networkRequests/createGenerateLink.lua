-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingShareLinks.NetworkingShareLinks.networkRequests.createGenerateLink
-- Decompile time: 1.49 ms

local SHARELINKS_URL = require(script.Parent.Parent.SHARELINKS_URL)
require(script.Parent.Parent.networkingShareLinkTypes)

local Packages = script:FindFirstAncestor("Packages")
local tutils = require(Packages.tutils)
local HttpService = game:GetService("HttpService")

return function(a1) -- Line: 9; upvalues: tutils (val), SHARELINKS_URL (val), HttpService (val)
    local v1 = a1.roduxNetworking.POST(
        {Name = "create-link"},
        function(a1, a2) -- Line: 14; upvalues: tutils (upval), SHARELINKS_URL (upval), HttpService (upval)
            local v1 = tutils.deepCopy(a2)
            v1.linkType = nil

            return ((a1(SHARELINKS_URL):path("v1")):path("create-link")):body({
                linkType = a2.linkType,
                data = if next(v1) == nil then nil else HttpService:JSONEncode(v1),
            })
        end
    )

    if a1.useMockedResponse then
        v1.Mock.clear()

        v1.Mock.reply(function() -- Line: 27
            return {responseBody = {linkId = "42685"}}
        end)
    end

    return v1
end