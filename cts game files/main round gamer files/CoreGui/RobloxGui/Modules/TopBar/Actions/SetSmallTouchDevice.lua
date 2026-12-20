-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.SetSmallTouchDevice
-- Decompile time: 1.01 ms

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
        return {isSmallTouchDevice = a1}
    end
))