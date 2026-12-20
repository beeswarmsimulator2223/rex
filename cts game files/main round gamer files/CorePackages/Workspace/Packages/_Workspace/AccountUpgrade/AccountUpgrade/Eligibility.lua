-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Eligibility
-- Decompile time: 0.40 ms

local Parent = (script:FindFirstAncestor("AccountUpgrade")).Parent
return {
    AccessResponseEnum = (require(Parent.AmpUpsell)).AmpEnums.AccessResponseEnum,
    getAvailability = require(script.getAvailability),
}