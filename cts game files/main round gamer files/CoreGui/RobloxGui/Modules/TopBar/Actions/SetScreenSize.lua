-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.SetScreenSize
-- Decompile time: 0.76 ms

local CorePackages = game:GetService("CorePackages")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeScreenSize then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1) -- Line: 11
        return {screenSize = a1}
    end
))