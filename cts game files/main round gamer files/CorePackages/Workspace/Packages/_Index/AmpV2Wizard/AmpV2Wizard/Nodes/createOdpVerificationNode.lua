-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.createOdpVerificationNode
-- Decompile time: 2.56 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)

require(AmpV2Wizard.Types)

local OdpAnalytics = require(AmpV2Wizard.OdpAnalytics)
local WizardSpinner = require(AmpV2Wizard.WizardSpinner)
local Types_2 = require(AmpV2Wizard.OdpVerification.Types)
local useOdpVerification = require(AmpV2Wizard.OdpVerification.useOdpVerification)
local FFlagAmpV2WizardVerificationDiagnostics = require(AmpV2Wizard.FFlagAmpV2WizardVerificationDiagnostics)
local VendorOutcome = Types_2.VendorOutcome

return function(a1)
    -- Line: 33
    -- upvalues: OdpAnalytics (val), useOdpVerification (val), FFlagAmpV2WizardVerificationDiagnostics (val)
    -- upvalues: VendorOutcome (val), React (val), WizardSpinner (val)
    return function(a1_2)
        -- Line: 34
        -- upvalues: OdpAnalytics (upval), useOdpVerification (upval), a1 (val)
        -- upvalues: FFlagAmpV2WizardVerificationDiagnostics (upval), VendorOutcome (upval), React (upval)
        -- upvalues: WizardSpinner (upval)
        local props = a1_2.props
        local report = a1_2.report
        local u6 = OdpAnalytics.useOdpAnalytics(a1_2.ctx)
        local v1 = useOdpVerification
        local v2 = {sessionId = props.sessionId or "", method = a1}
        v2.flowId = if not FFlagAmpV2WizardVerificationDiagnostics then
            nil
        else
            if not a1_2.ctx.analytics then nil else a1_2.ctx.analytics.flowId
        v2.analyticsSessionId = if not FFlagAmpV2WizardVerificationDiagnostics then
            nil
        else
            a1_2.ctx.analyticsSessionId

        function v2.onSettled(a1_2)
            -- Line: 46
            -- upvalues: VendorOutcome (upval), report (val), u6 (val), a1 (upval)
            -- upvalues: FFlagAmpV2WizardVerificationDiagnostics (upval)
            if a1_2.outcome == VendorOutcome.Submitted then
                report("Submitted")
                return
            end

            if a1_2.outcome == VendorOutcome.Cancelled then
                report("Cancel")
                return
            end

            u6.verificationFailed(a1, a1_2.failure)

            if FFlagAmpV2WizardVerificationDiagnostics then
                report(
                    "Failure",
                    {reason = a1_2.failure, diagnostic = a1_2.diagnostic}
                )
                return
            end

            report(
                "Failure",
                {reason = a1_2.failure}
            )
        end

        v1(v2)

        return React.createElement(WizardSpinner)
    end
end