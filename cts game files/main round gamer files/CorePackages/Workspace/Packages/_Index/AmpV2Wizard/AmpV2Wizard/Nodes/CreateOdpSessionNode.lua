-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.CreateOdpSessionNode
-- Decompile time: 2.02 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)

require(AmpV2Wizard.Types)

local WizardSpinner = require(AmpV2Wizard.WizardSpinner)
local OdpSessionApiContext = require(AmpV2Wizard.OdpSessionApiContext)

return function(a1) -- Line: 20; upvalues: React (val), OdpSessionApiContext (val), WizardSpinner (val)
    local report = a1.report
    local props = a1.props
    local u6 = React.useContext(OdpSessionApiContext)

    React.useEffect(
        function() -- Line: 28; upvalues: props (val), u6 (val), report (val)
            local u0 = false
            ;((u6.startOdpSession({
                requestType = props.requestType,
                requestDetails = props.requestDetails,
                isOdpInitiatedRequest = props.isOdpInitiated,
                odpProfileId = props.odpProfileId,
            })):andThen(function(a1) -- Line: 39; upvalues: u0 (ref), report (upval)
                if not u0 then
                    report(
                        "Success",
                        {odpSessionId = a1.odpSessionId}
                    )
                end
            end)):catch(function() -- Line: 44; upvalues: u0 (ref), report (upval)
                if not u0 then
                    report("Error")
                end
            end)

            return function() -- Line: 50; upvalues: u0 (ref)
                u0 = true
            end
        end,
        {}
    )

    return React.createElement(WizardSpinner)
end