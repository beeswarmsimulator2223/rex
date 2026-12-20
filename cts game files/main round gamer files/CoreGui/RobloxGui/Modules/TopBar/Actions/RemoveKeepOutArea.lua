-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.RemoveKeepOutArea
-- Decompile time: 0.91 ms

local CorePackages = game:GetService("CorePackages")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeKeepOutAreas then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1) -- Line: 11
        return {id = a1}
    end
))