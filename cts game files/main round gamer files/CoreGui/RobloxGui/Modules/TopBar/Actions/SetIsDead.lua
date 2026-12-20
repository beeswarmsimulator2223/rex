-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.SetIsDead
-- Decompile time: 1.34 ms

local CorePackages = game:GetService("CorePackages")
local FFlagTopBarSignalizeHealthBar = (require(CorePackages.Workspace.Packages.CoreGuiCommon)).Flags.FFlagTopBarSignalizeHealthBar
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if FFlagTopBarSignalizeHealthBar then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1) -- Line: 9
        return {isDead = a1}
    end
))