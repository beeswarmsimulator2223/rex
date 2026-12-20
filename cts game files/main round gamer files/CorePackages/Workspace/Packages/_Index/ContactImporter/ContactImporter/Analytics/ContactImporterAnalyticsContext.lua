-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Analytics.ContactImporterAnalyticsContext
-- Decompile time: 0.83 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local dependencies = require(ContactImporter.dependencies)

return dependencies.Roact.createContext({fireAnalyticsEvent = dependencies.Dash.noop})