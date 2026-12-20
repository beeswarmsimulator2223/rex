-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.SetEmotesEnabled
-- Decompile time: 1.01 ms

local CorePackages = game:GetService("CorePackages")
local Parent_2 = script.Parent.Parent
local FFlagTopBarDeprecateMoreMenuRodux = require(Parent_2.Flags.FFlagTopBarDeprecateMoreMenuRodux)
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if FFlagTopBarDeprecateMoreMenuRodux then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1) -- Line: 11
        return {enabled = a1}
    end
))