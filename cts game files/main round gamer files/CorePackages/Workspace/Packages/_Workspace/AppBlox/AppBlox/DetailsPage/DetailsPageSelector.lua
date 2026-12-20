-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.DetailsPageSelector
-- Decompile time: 1.69 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local DetailsPageTemplate = require(script.Parent.DetailsPageTemplate)
local DetailsPageTenfootTemplate = require(script.Parent.DetailsPageTenfootTemplate)
local DeviceType = require(Parent.RobloxAppEnums).DeviceType
local React = require(Parent.React)
local u23 = {
    [DeviceType.Console] = DetailsPageTenfootTemplate,
    [DeviceType.Phone] = DetailsPageTemplate,
    [DeviceType.Desktop] = DetailsPageTemplate,
    [DeviceType.Unknown] = DetailsPageTemplate,
    [DeviceType.Tablet] = DetailsPageTemplate,
    [DeviceType.VR] = DetailsPageTemplate,
}

return function(a1) -- Line: 32; upvalues: u23 (val), DetailsPageTemplate (val), React (val); types: a1: table
    return React.createElement(u23[a1.deviceType] or DetailsPageTemplate, a1.detailsPageProps)
end