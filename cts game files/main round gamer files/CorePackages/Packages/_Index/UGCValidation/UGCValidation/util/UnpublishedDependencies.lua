-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.UnpublishedDependencies
-- Decompile time: 2.38 ms

local Parent = script.Parent.Parent
local APIUtil = require(Parent.util.APIUtil)

require(Parent.util.Types)

local getFFlagUGCValidateDescendantIdsPublished = require(Parent.flags.getFFlagUGCValidateDescendantIdsPublished)
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local u30 = ("https://apis.%*assets/rcc/v1/assets/"):format((APIUtil.getBaseDomain()))
local u31 = {}

function u31.getLatestVersionNumber(a1)
    -- Line: 22
    -- upvalues: HttpService (val), HttpRbxApiService (val), u30 (val)
    -- types: a1: string
    local revisionId = HttpService:JSONDecode((HttpRbxApiService:GetAsyncFullUrl(u30 .. a1))).revisionId
    return assert(tonumber(revisionId), (("Unexpected revisionId %*"):format(revisionId)))
end

function u31.getVersion(a1, a2)
    -- Line: 29
    -- upvalues: u31 (val), HttpService (val), HttpRbxApiService (val), u30 (val)
    -- types: a1: string, a2: number?
    return HttpService:JSONDecode((HttpRbxApiService:GetAsyncFullUrl((("%*%*/versions/%*"):format(u30, a1, a2 or u31.getLatestVersionNumber(a1))))))
end

function u31.shouldReturnOnLoadFailure(a1) -- Line: 36; upvalues: getFFlagUGCValidateDescendantIdsPublished (val)
    local v1 = getFFlagUGCValidateDescendantIdsPublished()

    if v1 then
        v1 = false

        if a1.universeId == nil then
            v1 = false

            if a1.token == nil then
                v1 = not a1.allowEditableInstances
            end
        end
    end

    return v1
end

return u31