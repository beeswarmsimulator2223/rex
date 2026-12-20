-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.SetTopBarEnabled
-- Decompile time: 0.91 ms

local CorePackages = game:GetService("CorePackages")
local Parent_2 = script.Parent.Parent
local FFlagTopBarDeprecateDisplayOptionsRodux = require(Parent_2.Flags.FFlagTopBarDeprecateDisplayOptionsRodux)
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if FFlagTopBarDeprecateDisplayOptionsRodux then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1) -- Line: 12
        return {enabled = a1}
    end
))