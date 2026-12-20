-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.RemoteParentRequestNode
-- Decompile time: 0.95 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
require(AmpV2Wizard.Types)

local createVpcNode = require(AmpV2Wizard.Nodes.createVpcNode)
local ParentConsent = createVpcNode("ParentConsent")
local ParentLink = createVpcNode("ParentLink")

return function(a1) -- Line: 17; upvalues: ParentConsent (val), ParentLink (val)
    if (a1.props.action or "ParentLink") == "ParentConsent" then
        return ParentConsent(a1)
    end

    return ParentLink(a1)
end