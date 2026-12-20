-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.buildEntrypointRequest
-- Decompile time: 0.73 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
require(AmpV2Wizard.Types)

local ComponentRegistry = require(AmpV2Wizard.ComponentRegistry)

return function(a1, a2, a3, a4, a5) -- Line: 17; upvalues: ComponentRegistry (val); types: a3: string, a5: table?
    return {
        target = a1,
        flow = a2,
        surface = a3,
        client = {clientCapabilities = ComponentRegistry.capabilities(a4)},
        extraProps = a5,
    }
end