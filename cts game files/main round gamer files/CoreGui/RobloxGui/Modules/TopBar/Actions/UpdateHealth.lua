-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.UpdateHealth
-- Decompile time: 0.87 ms

local CorePackages = game:GetService("CorePackages")
local FFlagTopBarSignalizeHealthBar = (require(CorePackages.Workspace.Packages.CoreGuiCommon)).Flags.FFlagTopBarSignalizeHealthBar
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if FFlagTopBarSignalizeHealthBar then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 9
        return {health = a1, maxHealth = a2}
    end
))