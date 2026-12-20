-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.SessionPollingNode
-- Decompile time: 2.30 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)

require(AmpV2Wizard.Types)

local WizardSpinner = require(AmpV2Wizard.WizardSpinner)
local AuthorizationLoadingModal = require(AmpV2Wizard.AuthorizationLoadingModal)
local FFlagAmpV2WizardAuthorizationModal = require(AmpV2Wizard.FFlagAmpV2WizardAuthorizationModal)

return function(a1)
    -- Line: 13
    -- upvalues: React (val), FFlagAmpV2WizardAuthorizationModal (val), AuthorizationLoadingModal (val)
    -- upvalues: WizardSpinner (val)
    local report = a1.report
    local props = a1.props
    local u4 = props.pollIntervalMs or 2000
    local v1 = {props, u4, report}

    React.useEffect(
        function() -- Line: 21; upvalues: u4 (val), report (val)
            local u4_2 = task.delay(
                u4 / 1000,
                function() -- Line: 22; upvalues: report (upval)
                    report("Poll")
                end
            )
            return function() -- Line: 25; upvalues: u4_2 (val)
                task.cancel(u4_2)
            end
        end,
        v1
    )

    if FFlagAmpV2WizardAuthorizationModal and a1.dismiss ~= nil then
        return React.createElement(
            AuthorizationLoadingModal,
            {onCancel = a1.dismiss}
        )
    end

    return React.createElement(WizardSpinner)
end