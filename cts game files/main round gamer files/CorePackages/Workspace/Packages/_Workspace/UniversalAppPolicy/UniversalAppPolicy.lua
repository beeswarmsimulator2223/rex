-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalAppPolicy.UniversalAppPolicy
-- Decompile time: 0.89 ms

require(script.PolicyTypes)

local CrossPlayCapabilities = require(script.Enum.CrossPlayCapabilities)

return {
    getAppFeaturePolicies = require(script.getAppFeaturePolicies),
    GetAppPolicyStore = require(script.GetAppPolicyStore),
    AppFeaturePolicies = require(script.AppFeaturePolicies),
    RoactAppPolicy = require(script.RoactAppPolicy),
    UniversalAppPolicy = require(script.UniversalAppPolicy),
    useAppPolicy = require(script.useAppPolicy),
    Enum = {CrossPlayCapabilities = CrossPlayCapabilities},
}