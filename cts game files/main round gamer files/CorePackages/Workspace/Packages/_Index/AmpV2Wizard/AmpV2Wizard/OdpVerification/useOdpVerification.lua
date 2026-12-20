-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.OdpVerification.useOdpVerification
-- Decompile time: 11.63 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local Context = require(AmpV2Wizard.OdpVerification.Context)
local Types = require(AmpV2Wizard.OdpVerification.Types)
local resolveVerificationPresentation = require(AmpV2Wizard.OdpVerification.resolveVerificationPresentation)
local VerificationDiagnostics = require(AmpV2Wizard.OdpVerification.VerificationDiagnostics)
local FFlagAmpV2WizardVerificationDiagnostics = require(AmpV2Wizard.FFlagAmpV2WizardVerificationDiagnostics)
local VerificationPresentation = resolveVerificationPresentation.VerificationPresentation
local VendorFailure = Types.VendorFailure
local VendorOutcome = Types.VendorOutcome

return function(a1)
    -- Line: 40
    -- upvalues: React (val), Context (val), useAppPolicy (val), resolveVerificationPresentation (val)
    -- upvalues: FFlagAmpV2WizardVerificationDiagnostics (val), VerificationDiagnostics (val), VendorOutcome (val)
    -- upvalues: VendorFailure (val), VerificationPresentation (val)
    -- types: a1: table
    local u4 = React.useContext(Context)
    local u7 = useAppPolicy(function(a1) -- Line: 44
        return a1.getHasWebViewSupportForFAE()
    end)
    local u11 = React.useRef(a1.onSettled)
    u11.current = a1.onSettled
    local useEffect = React.useEffect
    local v1 = {a1.sessionId, a1.method, u7}

    useEffect(
        function()
            -- Line: 56
            -- upvalues: u4 (val), resolveVerificationPresentation (upval), u7 (val)
            -- upvalues: FFlagAmpV2WizardVerificationDiagnostics (upval), VerificationDiagnostics (upval), a1 (val)
            -- upvalues: VendorOutcome (upval), u11 (val), VendorFailure (upval), VerificationPresentation (upval)
            local api = u4.api
            local personaInquiryService = u4.personaInquiryService
            local openWebView = u4.openWebView
            local externalBrowser = u4.externalBrowser
            local u18 = resolveVerificationPresentation.resolveVerificationPresentation(personaInquiryService.isAvailable(), u7 == true)
            local u19 = false
            local u20 = false
            local u21 = nil
            local u43 = nil
            local u23 = "start_request"
            local u24 = nil
            local u25 = nil
            local u26 = nil
            local u27 = nil

            if FFlagAmpV2WizardVerificationDiagnostics then
                local success, err = pcall(VerificationDiagnostics.beginAttempt, a1.sessionId, a1.method, u18, a1.flowId, a1.analyticsSessionId)

                if success then
                    u43 = err
                end
            end

            local function settle(a1, a2)
                -- Line: 91
                -- upvalues: u20 (ref), u19 (ref), FFlagAmpV2WizardVerificationDiagnostics (upval)
                -- upvalues: VendorOutcome (upval), u43 (ref), VerificationDiagnostics (upval), u23 (ref), u24 (ref)
                -- upvalues: u25 (ref), u26 (ref), u27 (ref), u11 (upval)
                if not u20 and not u19 then
                    u20 = true
                    local v1 = {outcome = a1, failure = a2}

                    if FFlagAmpV2WizardVerificationDiagnostics and a1 == VendorOutcome.Failed and u43 then
                        local v2 = u27
                        local success, err = pcall(VerificationDiagnostics.completeFailure, u43, u23, u24, u25, u26, v2)

                        if success then
                            v1.diagnostic = err
                        end
                    end

                    u11.current(v1)
                end
            end

            local function startNative(a1)
                -- Line: 114
                -- upvalues: FFlagAmpV2WizardVerificationDiagnostics (upval), u24 (ref), u25 (ref), u23 (ref)
                -- upvalues: personaInquiryService (val), u27 (ref), u26 (ref), settle (val), VendorOutcome (upval)
                -- upvalues: VendorFailure (upval)
                -- types: a1: string
                if FFlagAmpV2WizardVerificationDiagnostics then
                    u24 = a1
                    u25 = os.clock()
                    u23 = "inquiry_invocation"
                end

                ;((personaInquiryService.startInquiry(a1)):andThen(function(a1)
                    -- Line: 122
                    -- upvalues: FFlagAmpV2WizardVerificationDiagnostics (upval), u27 (upval), u26 (upval), u23 (upval)
                    -- upvalues: settle (upval), VendorOutcome (upval), VendorFailure (upval)
                    local resultType = a1

                    if FFlagAmpV2WizardVerificationDiagnostics then
                        if typeof(a1) == "table" then
                            resultType = a1.resultType
                            u27 = a1.debugMessage
                        end

                        u26 = resultType
                        u23 = "native_result"
                    end

                    if resultType == Enum.FacialAgeEstimationResultType.Complete then
                        settle(VendorOutcome.Submitted)
                        return
                    end

                    if resultType == Enum.FacialAgeEstimationResultType.Cancel then
                        settle(VendorOutcome.Cancelled)
                        return
                    end

                    settle(VendorOutcome.Failed, VendorFailure.VendorError)
                end)):catch(function(a1)
                    -- Line: 141
                    -- upvalues: FFlagAmpV2WizardVerificationDiagnostics (upval), u23 (upval), u27 (upval)
                    -- upvalues: settle (upval), VendorOutcome (upval), VendorFailure (upval)
                    if FFlagAmpV2WizardVerificationDiagnostics then
                        u23 = "inquiry_rejection"
                        u27 = a1
                    end

                    settle(VendorOutcome.Failed, VendorFailure.VendorError)
                end)
            end

            ;((api.startOdpVerification({sessionId = a1.sessionId, verificationType = a1.method})):andThen(function(a1)
                -- Line: 151
                -- upvalues: u19 (ref), FFlagAmpV2WizardVerificationDiagnostics (upval), u23 (ref), u24 (ref), u18 (val)
                -- upvalues: VerificationPresentation (upval), settle (val), VendorOutcome (upval)
                -- upvalues: VendorFailure (upval), startNative (val), u21 (ref), openWebView (val)
                -- upvalues: externalBrowser (val)
                if u19 then
                    return
                end

                if FFlagAmpV2WizardVerificationDiagnostics then
                    u23 = "start_response"
                    u24 = a1.sessionIdentifier
                end

                if u18 == VerificationPresentation.Native then
                    if a1.sessionIdentifier ~= nil then
                        startNative(a1.sessionIdentifier)
                        return
                    end

                    if FFlagAmpV2WizardVerificationDiagnostics then
                        u23 = "missing_inquiry_id"
                    end

                    settle(VendorOutcome.Failed, VendorFailure.StartFailed)

                    return
                end

                if a1.verificationLink == nil then
                    if FFlagAmpV2WizardVerificationDiagnostics then
                        u23 = "missing_verification_link"
                    end

                    settle(VendorOutcome.Failed, VendorFailure.StartFailed)

                    return
                end

                if u18 == VerificationPresentation.InAppWebView then
                    if FFlagAmpV2WizardVerificationDiagnostics then
                        u23 = "webview_presentation"
                    end

                    u21 = openWebView(
                        a1.verificationLink,
                        "",
                        function() -- Line: 184; upvalues: settle (upval), VendorOutcome (upval)
                            settle(VendorOutcome.Submitted)
                        end
                    )

                    return
                end

                if FFlagAmpV2WizardVerificationDiagnostics then
                    u23 = "external_presentation"
                end

                externalBrowser.open(a1.verificationLink)
                settle(VendorOutcome.Submitted)
            end)):catch(function(a1)
                -- Line: 198
                -- upvalues: FFlagAmpV2WizardVerificationDiagnostics (upval), u27 (ref), settle (val)
                -- upvalues: VendorOutcome (upval), VendorFailure (upval)
                if FFlagAmpV2WizardVerificationDiagnostics then
                    u27 = a1
                end

                settle(VendorOutcome.Failed, VendorFailure.StartFailed)
            end)

            return function() -- Line: 205; upvalues: u19 (ref), u21 (ref)
                u19 = true

                if u21 then
                    u21()
                end
            end
        end,
        v1
    )
end