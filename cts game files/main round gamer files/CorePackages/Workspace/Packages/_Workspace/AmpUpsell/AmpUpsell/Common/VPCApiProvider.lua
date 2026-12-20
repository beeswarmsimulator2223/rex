-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Common.VPCApiProvider
-- Decompile time: 6.52 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local HttpService = game:GetService("HttpService")
local VPCRequestTypeEnum = require(AmpUpsell.Common.Enums).VPCRequestTypeEnum
local u27 = UrlBuilder.new({path = "child-requests-api/v1/send-request-to-new-parent", base = UrlBase.APIS})
local u31 = UrlBuilder.new({path = "child-requests-api/v1/send-request-to-all-parents", base = UrlBase.APIS})
local u35 = UrlBuilder.new({path = "user-settings-api/v1/account-insights/parent-emails", base = UrlBase.APIS})

return {
    sendRequestToNewParent = function(a1, a2, a3, a4, a5)
        -- Line: 29
        -- upvalues: u27 (val), VPCRequestTypeEnum (val), HttpService (val)
        -- types: a2: string, a3: table, a4: table, a5: string?
        local v1 = u27()
        local LinkToChild = not (a3 ~= nil) and VPCRequestTypeEnum.LinkToChild or a3[1]

        return ((a1(
            v1,
            "POST",
            {
                postBody = HttpService:JSONEncode({
                    email = a2,
                    requestType = LinkToChild,
                    requestDetails = a4,
                    analyticsSessionId = if a5 == "" then nil else a5,
                }),
                headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            }
        )):andThen(function(a1) -- Line: 52
            return {
                sessionId = a1.responseBody.sessionId,
                lockedUntil = a1.responseBody.lockedUntil,
            }
        end)):catch(function(a1) -- Line: 58; upvalues: HttpService (upval)
            local err
            _, err = pcall(function() -- Line: 59; upvalues: HttpService (upval), a1 (val)
                return HttpService:JSONDecode(a1.Body)
            end)

            error({code = err.code, message = err.message})
        end)
    end,
    sendRequestToAllParents = function(a1, a2, a3, a4)
        -- Line: 74
        -- upvalues: u31 (val), HttpService (val)
        -- types: a2: table, a3: table?, a4: string?
        return ((a1(
            u31(),
            "POST",
            {
                postBody = HttpService:JSONEncode({
                    requestType = a2[1],
                    requestDetails = a3,
                    analyticsSessionId = if a4 == "" then nil else a4,
                }),
                headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            }
        )):andThen(function(a1) -- Line: 94
            return {
                sessionId = a1.responseBody.sessionId,
                lockedUntil = a1.responseBody.lockedUntil,
            }
        end)):catch(function(a1) -- Line: 100; upvalues: HttpService (upval)
            local err
            _, err = pcall(function() -- Line: 101; upvalues: HttpService (upval), a1 (val)
                return HttpService:JSONDecode(a1.Body)
            end)

            error({code = err.code, message = err.message})
        end)
    end,
    getLinkedParentEmails = function(a1) -- Line: 114; upvalues: u35 (val)
        return ((a1(
            u35(),
            "GET",
            {headers = {["Content-Type"] = "application/json", Accept = "application/json"}}
        )):andThen(function(a1) -- Line: 122
            return {parentEmails = a1.responseBody.parentEmails}
        end)):catch(function(a1) -- Line: 127
            error({})
        end)
    end,
}