-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Receive.ReceiveBlockSheet
-- Decompile time: 2.69 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local TransferFAEBlockSheet = require(CurrencyTransfers.Components.Generic.TransferFAEBlockSheet)
local VPCBlockContainer = require(CurrencyTransfers.Components.Generic.VPCBlockContainer)
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)

require(CurrencyTransfers.Enums.TransferDirection)

local AmpWizardTransferConstants = require(CurrencyTransfers.Constants.AmpWizardTransferConstants)

return function(a1)
    -- Line: 22
    -- upvalues: useTransferStore (val), AmpWizardTransferConstants (val), React (val), TransferFAEBlockSheet (val)
    -- upvalues: VPCBlockContainer (val)
    -- types: a1: table
    local v1 = useTransferStore()
    local v2 = v1.getDirection(false)
    local v3 = v1.getAmpRecourseActions(false)
    local v4 = v1.getAmpFeatureCheck(false)
    local v5 = false
    local v6 = false

    if v3 then
        for i, v in ipairs(v3) do
            if v == AmpWizardTransferConstants.RECOURSE_ID_VERIFICATION
                or v == AmpWizardTransferConstants.RECOURSE_AGE_ESTIMATION then
                v5 = true
            elseif v == AmpWizardTransferConstants.RECOURSE_PARENT_LINK
                or v == AmpWizardTransferConstants.RECOURSE_PARENT_CONSENT then
                v6 = true
            end
        end
    end

    if v5 and v2 then
        return React.createElement(
            TransferFAEBlockSheet,
            {direction = v2, ampRecourseActions = v3, ampFeatureCheck = v4}
        )
    end

    if v6 and v2 then
        return React.createElement(
            VPCBlockContainer,
            {direction = v2, ampRecourseActions = v3, ampFeatureCheck = v4}
        )
    end

    return React.createElement(React.Fragment)
end