-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.installReducer.ShowContactImporterParams
-- Decompile time: 2.62 ms

local Parent = script.Parent.Parent
local dependencies = require(Parent.dependencies)
local SetContactImporterDisplayLogic = require(Parent.Actions.SetContactImporterDisplayLogic)
local UpdateContactImporterModalLogic = dependencies.SocialModalsCommon.Actions.UpdateContactImporterModalLogic
local SetIsPhoneVerified = require(Parent.Actions.SetIsPhoneVerified)
local UpdateIsDiscoverabilityUnset = dependencies.SocialModalsCommon.Actions.UpdateIsDiscoverabilityUnset
local Rodux = dependencies.Rodux
local llama = dependencies.llama
local Constants = require(Parent.Common.Constants)
local v1 = {
    [Constants.SHOULD_SHOW_CONTACT_IMPORTER_FEATURE] = false,
    [Constants.SHOULD_SHOW_CONTACT_IMPORTER_UPSELL_MODAL] = false,
    ["hasOSPermissions"] = false,
    ["isPhoneVerified"] = false,
    ["isDiscoverabilityUnset"] = false,
}
local createReducer = Rodux.createReducer
local v2 = {}

v2[SetContactImporterDisplayLogic.name] = function(a1, a2) -- Line: 40; upvalues: Constants (val); types: a1: table
    local hasOSPermissions = a2.hasOSPermissions
    local isPhoneVerified = a2.isPhoneVerified
    local shouldShowContactImporterUpsellAgain = a2.shouldShowContactImporterUpsellAgain
    local phoneNumberDiscoverability = a2.phoneNumberDiscoverability

    return {
        [Constants.SHOULD_SHOW_CONTACT_IMPORTER_FEATURE] = true,
        [Constants.SHOULD_SHOW_CONTACT_IMPORTER_UPSELL_MODAL] = not (hasOSPermissions and a2.isUserOptedInLocalStorage) and shouldShowContactImporterUpsellAgain,
        ["hasOSPermissions"] = hasOSPermissions,
        ["isPhoneVerified"] = isPhoneVerified,
        ["isDiscoverabilityUnset"] = phoneNumberDiscoverability == Constants.DISCOVERABILITY_UNSET,
    }
end

v2[UpdateContactImporterModalLogic.name] = function(a1, a2)
    -- Line: 60
    -- upvalues: llama (val), Constants (val)
    -- types: a1: table, a2: table
    local join = llama.Dictionary.join
    local v1 = {hasOSPermissions = a2.hasOSPermissions}
    v1[Constants.SHOULD_SHOW_CONTACT_IMPORTER_UPSELL_MODAL] = a2[Constants.SHOULD_SHOW_CONTACT_IMPORTER_UPSELL_MODAL]

    return (join(a1, v1))
end

v2[SetIsPhoneVerified.name] = function(a1, a2) -- Line: 68; upvalues: llama (val); types: a1: table
    return llama.Dictionary.join(
        a1,
        {isPhoneVerified = a2.isPhoneVerified}
    )
end

v2[UpdateIsDiscoverabilityUnset.name] = function(a1, a2)
    -- Line: 73
    -- upvalues: llama (val)
    -- types: a1: table, a2: table
    return llama.Dictionary.join(
        a1,
        {isDiscoverabilityUnset = a2.isDiscoverabilityUnset}
    )
end

return createReducer(v1, v2)