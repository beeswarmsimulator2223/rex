-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.ComponentRegistry
-- Decompile time: 2.61 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
require(AmpV2Wizard.Types)

local FFlagAmpV2WizardRetryAmp = require(AmpV2Wizard.Flags.FFlagAmpV2WizardRetryAmp)
local TextScreenNode = require(AmpV2Wizard.Nodes.TextScreenNode)
local OdpHandoffNode = require(AmpV2Wizard.Nodes.OdpHandoffNode)
local CreateOdpSessionNode = require(AmpV2Wizard.Nodes.CreateOdpSessionNode)
local PinEntryNode = require(AmpV2Wizard.Nodes.PinEntryNode)
local UserAgreementNode = require(AmpV2Wizard.Nodes.UserAgreementNode)
local AgreementConsentsNode = require(AmpV2Wizard.Nodes.AgreementConsentsNode)
local VerificationMethodSelectionNode = require(AmpV2Wizard.Nodes.VerificationMethodSelectionNode)
local SessionPollingNode = require(AmpV2Wizard.Nodes.SessionPollingNode)
local RedirectNode = require(AmpV2Wizard.Nodes.RedirectNode)
local RemoteParentRequestNode = require(AmpV2Wizard.Nodes.RemoteParentRequestNode)
local OdpAgeEstimationNode = require(AmpV2Wizard.Nodes.OdpAgeEstimationNode)
local OdpGovernmentIdNode = require(AmpV2Wizard.Nodes.OdpGovernmentIdNode)
local u60 = {TextScreen = {component = TextScreenNode}}
u60.OdpHandoff = {fillsViewport = true, component = OdpHandoffNode}
u60.CreateOdpSession = {ownsLoadingState = true, component = CreateOdpSessionNode}
u60.PinEntry = {fillsViewport = true, component = PinEntryNode}
u60.UserAgreement = {fillsViewport = true, component = UserAgreementNode}
u60.AgreementConsents = {fillsViewport = true, component = AgreementConsentsNode}
u60.VerificationMethodSelection = {fillsViewport = true, component = VerificationMethodSelectionNode}
u60.SessionPolling = {ownsLoadingState = true, component = SessionPollingNode}
u60.Redirect = {ownsLoadingState = true, component = RedirectNode}
u60.RemoteParentRequest = {ownsLoadingState = true, component = RemoteParentRequestNode}
u60.OdpAgeEstimation = {ownsLoadingState = true, component = OdpAgeEstimationNode}
u60.OdpGovernmentId = {ownsLoadingState = true, component = OdpGovernmentIdNode}
local u73 = {default = u60}

function u73.get(a1, a2) -- Line: 63; types: a2: string
    local v1 = a1[a2]

    if v1 then
        return v1.component
    end

    return nil
end

function u73.ownsLoadingState(a1, a2) -- Line: 69; types: a2: string
    local v1 = a1[a2]
    local v2 = false

    if v1 ~= nil then
        v2 = v1.ownsLoadingState == true
    end

    return v2
end

function u73.fillsViewport(a1, a2) -- Line: 75; types: a2: string
    local v1 = a1[a2]
    local v2 = false

    if v1 ~= nil then
        v2 = v1.fillsViewport == true
    end

    return v2
end

function u73.capabilities(a1)
    -- Line: 82
    -- upvalues: u60 (val), FFlagAmpV2WizardRetryAmp (val), u73 (val), RemoteParentRequestNode (val)
    local v1 = a1 or u60
    local v2 = {}

    for i in v1 do
        table.insert(v2, i)
    end

    if FFlagAmpV2WizardRetryAmp and (u73.get(v1, "RemoteParentRequest")) == RemoteParentRequestNode then
        table.insert(v2, "RemoteParentRequestRetryAmp")
    end

    table.sort(v2)

    return v2
end

return u73