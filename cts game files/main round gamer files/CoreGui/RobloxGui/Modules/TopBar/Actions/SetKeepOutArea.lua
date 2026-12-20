-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Actions.SetKeepOutArea
-- Decompile time: 1.14 ms

local CorePackages = game:GetService("CorePackages")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

if require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeKeepOutAreas then
    return nil
end

return (makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 11
        return {id = a1, position = a2, size = a3}
    end
))