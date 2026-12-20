-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.getTextFilePickerExtensions
-- Decompile time: 0.50 ms

local u0 = {"txt", "md"}
local u3 = {"lua", "luau", "toml", "ts", "tsx", "js", "jsx"}

return function(a1) -- Line: 7; upvalues: u0 (val), u3 (val)
    if a1 == Enum.Platform.Android then
        return table.clone(u0)
    end

    return table.move(u3, 1, #u3, #u0 + 1, table.clone(u0))
end