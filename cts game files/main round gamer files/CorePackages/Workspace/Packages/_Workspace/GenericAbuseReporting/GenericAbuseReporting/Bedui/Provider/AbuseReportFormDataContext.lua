-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Provider.AbuseReportFormDataContext
-- Decompile time: 0.87 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

local FFlagAddThumbnailSelectorReport = require(Parent.SharedFlags).FFlagAddThumbnailSelectorReport

return React.createContext({
    custom = if not FFlagAddThumbnailSelectorReport then nil else {},
    formData = {},
    updateForm = function(a1, a2) -- Line: 16; types: a1: string, a2: string
    end,
    additionalReportTags = if not FFlagAddThumbnailSelectorReport then nil else {},
    updateAdditionalReportTags = if not FFlagAddThumbnailSelectorReport then
        nil
    else
        function(a1, a2) -- Line: 19; types: a1: string
        end,
})