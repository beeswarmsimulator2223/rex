-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.getParentModeChromeThemeStore
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("AmpV2Wizard")).Parent
local Signals = require(Parent.Signals)

return Signals.createComputed(function() -- Line: 13; upvalues: Signals (val)
    local v1, v2 = Signals.createSignal(false)
    return {getIsActive = v1, setIsActive = v2}
end)