-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.getContactImporterParams
-- Decompile time: 0.61 ms

local Parent = script.Parent.Parent
local getDeepValue = require(Parent.dependencies).SocialLibraries.Dictionary.getDeepValue
local RODUX_KEY = (require(Parent.Common.Constants)).RODUX_KEY

return function(a1) -- Line: 6; upvalues: getDeepValue (val), RODUX_KEY (val)
    return getDeepValue(a1, RODUX_KEY .. ".ShowContactImporterParams") or {}
end