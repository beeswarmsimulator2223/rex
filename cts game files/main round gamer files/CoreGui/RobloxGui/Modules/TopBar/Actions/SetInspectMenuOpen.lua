-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.SetInspectMenuOpen
-- Decompile time: 0.90 ms

local CorePackages = game:GetService("CorePackages")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeMenuOpen then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1) -- Line: 9
        return {inspectMenuOpen = a1}
    end
))