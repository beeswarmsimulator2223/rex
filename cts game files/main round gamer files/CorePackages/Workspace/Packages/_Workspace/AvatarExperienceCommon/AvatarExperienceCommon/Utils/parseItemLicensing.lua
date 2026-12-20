-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.parseItemLicensing
-- Decompile time: 3.20 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local RunService = game:GetService("RunService")
local ItemLicenseType = require(Parent.AvatarExperienceModel).Enums.ItemLicenseType
local normalize = require(script.Parent.normalize)
local getRawItemLicensingInfo = require(script.Parent.getRawItemLicensingInfo)
local FFlagAXMarketplaceLicensingItemDetails = (require(Parent.AvatarExperienceFlags)).FFlagAXMarketplaceLicensingItemDetails
local u30 = {ItemLicenseType.FirstParty, ItemLicenseType.ThirdParty}
local u54 = normalize.makeNormalizeTableFn({
    id = {fn = normalize.normalizeString},
    licenseType = normalize.makeRequired(normalize.makeNormalizeValueFn(u30)),
    badgeAssetId = {fn = normalize.normalizeString},
    name = {fn = normalize.normalizeString},
    licenseHolder = {fn = normalize.normalizeString},
    licenseDisplayName = if not FFlagAXMarketplaceLicensingItemDetails then nil else {fn = normalize.normalizeString},
})

return function(a1) -- Line: 29; upvalues: getRawItemLicensingInfo (val), RunService (val), u30 (val), u54 (val)
    local v1 = getRawItemLicensingInfo(a1) or a1
    local licenseType = if type(v1) ~= "table" then nil else v1.licenseType

    if RunService:IsStudio() and licenseType ~= nil and table.find(u30, licenseType) == nil then
        warn((("Unsupported item licensing type: %*"):format((tostring(licenseType)))))
    end

    return (u54(v1))
end