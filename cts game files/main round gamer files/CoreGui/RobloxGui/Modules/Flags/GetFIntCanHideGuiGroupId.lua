-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFIntCanHideGuiGroupId
-- Decompile time: 0.27 ms

return function() -- Line: 1
    local success, err = pcall(function() -- Line: 2
        return game:GetFastInt("CanHideGuiGroupId")
    end)
    return success and err
end