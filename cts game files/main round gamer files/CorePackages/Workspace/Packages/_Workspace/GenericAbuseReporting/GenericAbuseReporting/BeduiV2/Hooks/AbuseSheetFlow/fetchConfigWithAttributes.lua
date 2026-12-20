-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.fetchConfigWithAttributes
-- Decompile time: 2.87 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local ArgCheck = require(Parent.ArgCheck)
local Url = require(Parent.Http).Url

require(GenericAbuseReporting.Enums.AbuseVector)

local FFlagAbuseReportInExpPlayerListV3 = require(Parent.SharedFlags).FFlagAbuseReportInExpPlayerListV3
local FFlagAbuseReportSubmissionTargetV4 = require(Parent.SharedFlags).FFlagAbuseReportSubmissionTargetV4
local v1 = game:DefineFastFlag("AbuseReportSubmissionLegacyChatV5", false)
local u54 = if not require(GenericAbuseReporting.Flags.FFlagAbuseReportListTabsV6) then
    if not v1 then
        if not FFlagAbuseReportSubmissionTargetV4 then
            if not FFlagAbuseReportInExpPlayerListV3 then "&version=2" else "&version=3"
        else
            "&version=4"
    else
        if not FFlagAbuseReportSubmissionTargetV4 then
            if not FFlagAbuseReportSubmissionTargetV4 then
                if not FFlagAbuseReportInExpPlayerListV3 then "&version=2" else "&version=3"
            else
                "&version=4"
        else
            "&version=5"
else
    if not v1 then
        if not v1 then
            if not FFlagAbuseReportSubmissionTargetV4 then
                if not FFlagAbuseReportInExpPlayerListV3 then "&version=2" else "&version=3"
            else
                "&version=4"
        else
            if not FFlagAbuseReportSubmissionTargetV4 then
                if not FFlagAbuseReportSubmissionTargetV4 then
                    if not FFlagAbuseReportInExpPlayerListV3 then "&version=2" else "&version=3"
                else
                    "&version=4"
            else
                "&version=5"
    else
        if not FFlagAbuseReportSubmissionTargetV4 then
            if not v1 then
                if not FFlagAbuseReportSubmissionTargetV4 then
                    if not FFlagAbuseReportInExpPlayerListV3 then "&version=2" else "&version=3"
                else
                    "&version=4"
            else
                if not FFlagAbuseReportSubmissionTargetV4 then
                    if not FFlagAbuseReportSubmissionTargetV4 then
                        if not FFlagAbuseReportInExpPlayerListV3 then "&version=2" else "&version=3"
                    else
                        "&version=4"
                else
                    "&version=5"
        else
            "&version=6"

return function(a1, a2, a3)
    -- Line: 30
    -- upvalues: ArgCheck (val), LocalizationService (val), HttpService (val), Url (val), u54 (val)
    -- types: a3: table?
    ArgCheck.assert(a2, "abuseVector is required")
    ArgCheck.isType(a2, "string", "fetchConfigWithAttributes expects abuseVector as a string")

    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local v1 = ""

    if a3 and next(a3) ~= nil then
        v1 = ("&attributes=%*"):format((HttpService:UrlEncode((HttpService:JSONEncode(a3)))))
    end

    return a1(("%*abuse-reporting/v1/dynamic-config?abuseVector=%*&locale=%*&entryPoint=ua%*%*"):format(Url.APIS_URL, HttpService:UrlEncode(a2), HttpService:UrlEncode(RobloxLocaleId), v1, u54), "GET")
end