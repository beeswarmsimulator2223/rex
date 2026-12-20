-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.UpdateCoreGuiEnabled
-- Decompile time: 0.87 ms

local CorePackages = game:GetService("CorePackages")
local Parent_2 = script.Parent.Parent
local FFlagTopBarDeprecateCoreGuiRodux = require(Parent_2.Flags.FFlagTopBarDeprecateCoreGuiRodux)
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if FFlagTopBarDeprecateCoreGuiRodux then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 11
        return {coreGuiType = a1, enabled = a2}
    end
))