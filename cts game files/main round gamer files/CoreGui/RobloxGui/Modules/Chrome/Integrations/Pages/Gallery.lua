-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Pages.Gallery
-- Decompile time: 2.89 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local CapturesPolicy = require(CorePackages.Workspace.Packages.CapturesInExperience).CapturesPolicy
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagFixSpatialUICaptures = SharedFlags.FFlagFixSpatialUICaptures
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local InGameMenuIntegrationUtils = require(script.Parent.InGameMenuIntegrationUtils)
local v1 = CapturesPolicy.PolicyImplementation.read()
local v2 = (if not v1 then false else CapturesPolicy.Mapper(v1).eligibleForCapturesFeature())
    and (if not isInExperienceUIVREnabled or not FFlagFixSpatialUICaptures then
        true
    else
        not isSpatial())

if not v2 then
    return nil
end

local CapturesPage = InGameMenuIntegrationUtils.createPageOpenSignal("CapturesPage")
local v3 = {id = "gallery", label = "Feature.Captures.Title.Gallery"}
local Available = if not v2 then
    Service.AvailabilitySignal.Unavailable
else
    Service.AvailabilitySignal.Available
v3.initialAvailability = Available
v3.sideSheetPlacement = SideSheetPlacement.BelowFold
v3.sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then
    nil
else
    SideSheetOpenBehavior.MenuBesideSheet

function v3.activated(a1) -- Line: 39; upvalues: InGameMenuIntegrationUtils (val), CapturesPage (val)
    InGameMenuIntegrationUtils.toggleIGMPage("CapturesPage", CapturesPage:get())
end

v3.isActivated = CapturesPage
v3.components = {
    Icon = function(a1) -- Line: 44; upvalues: CommonIcon (val), CapturesPage (val)
        return CommonIcon("Image", nil, CapturesPage)
    end,
}

return Service:register(v3)