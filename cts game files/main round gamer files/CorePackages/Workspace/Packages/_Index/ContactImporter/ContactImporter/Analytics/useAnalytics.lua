-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Analytics.useAnalytics
-- Decompile time: 0.66 ms

local Parent_2 = script.Parent.Parent
local React = (require(Parent_2.dependencies)).React
local ContactImporterAnalyticsContext = require(script.Parent.ContactImporterAnalyticsContext)

return function() -- Line: 6; upvalues: React (val), ContactImporterAnalyticsContext (val)
    return React.useContext(ContactImporterAnalyticsContext)
end