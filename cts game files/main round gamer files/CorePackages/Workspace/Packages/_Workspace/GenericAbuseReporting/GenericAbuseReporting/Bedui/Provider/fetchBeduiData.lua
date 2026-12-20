-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.fetchBeduiData
-- Decompile time: 0.89 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local LocalizationService = game:GetService("LocalizationService")
local ArgCheck = require(Parent.ArgCheck)
local Url = require(Parent.Http).Url

require(GenericAbuseReporting.Enums.AbuseVector)

return function(a1, a2) -- Line: 12; upvalues: ArgCheck (val), LocalizationService (val), Url (val)
    ArgCheck.assert(a2, "abuseVector is required")
    ArgCheck.isType(a2, "string", "fetchBeduiData expects abuseVector as a string")

    return a1(("%*abuse-reporting/v1/dynamic-dialog-sequential?context=%*&locale=%*&surface=ua&version=v1"):format(Url.APIS_URL, a2, LocalizationService.RobloxLocaleId), "GET")
end