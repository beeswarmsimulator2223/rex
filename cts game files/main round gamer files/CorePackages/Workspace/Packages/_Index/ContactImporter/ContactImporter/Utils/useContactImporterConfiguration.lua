-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Utils.useContactImporterConfiguration
-- Decompile time: 2.06 ms

local Parent = script.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local useSelector = dependencies.useSelector
local useSignalState = require(Parent_2.SignalsReact).useSignalState
local getContactImporterParams = require(script.Parent.getContactImporterParams)
local useUiModeInfo = require(Parent_2.RobloxAppHooks).useUiModeInfo
local UiMode = require(Parent_2.RobloxAppEnums).UiMode
local FFlagUseSignalsForIsLocalUserSoothsayer = require(Parent_2.SharedFlags).FFlagUseSignalsForIsLocalUserSoothsayer
local GetIsLocalUserSoothsayerStore = if not FFlagUseSignalsForIsLocalUserSoothsayer then
    nil
else
    require(Parent_2.IsLocalUserSoothsayerStore).GetIsLocalUserSoothsayerStore

return function(a1)
    -- Line: 15
    -- upvalues: FFlagUseSignalsForIsLocalUserSoothsayer (val), useSignalState (val)
    -- upvalues: GetIsLocalUserSoothsayerStore (val), useSelector (val), getContactImporterParams (val)
    -- upvalues: useUiModeInfo (val), UiMode (val)
    -- types: a1: table
    local policyIsEnabled, shouldShowContactImporterFeature
    local v1 = if not FFlagUseSignalsForIsLocalUserSoothsayer then
        useSelector(function(a1) -- Line: 18
            return a1.IsLocalUserSoothsayer
        end)
    else
        useSignalState(GetIsLocalUserSoothsayerStore(false).getIsLocalUserSoothsayer)
    local v2 = useSelector(getContactImporterParams)

    if useUiModeInfo().uiMode == UiMode.TenFoot or not v1 then
        policyIsEnabled = a1.policyIsEnabled
        shouldShowContactImporterFeature = v2.shouldShowContactImporterFeature
    else
        policyIsEnabled = true
        shouldShowContactImporterFeature = true
    end

    local v3 = policyIsEnabled and shouldShowContactImporterFeature

    return {
        shouldFetchContactImporterData = policyIsEnabled or false,
        shouldShowContactImporter = v3 or false,
        shouldShowContactImporterModal = v3 and v2.shouldShowContactImporterUpsellModal or false,
    }
end