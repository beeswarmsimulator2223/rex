-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.SetGameName
-- Decompile time: 1.22 ms

local CorePackages = game:GetService("CorePackages")
local Parent_2 = script.Parent.Parent
local FFlagTopBarDeprecateGameInfoRodux = require(Parent_2.Flags.FFlagTopBarDeprecateGameInfoRodux)
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if FFlagTopBarDeprecateGameInfoRodux then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1) -- Line: 11
        return {gameName = a1}
    end
))