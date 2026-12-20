-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Actions.SetInputType
-- Decompile time: 0.27 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    "SET_INPUT_TYPE",
    function(a1) -- Line: 5
        return {inputType = a1}
    end
)