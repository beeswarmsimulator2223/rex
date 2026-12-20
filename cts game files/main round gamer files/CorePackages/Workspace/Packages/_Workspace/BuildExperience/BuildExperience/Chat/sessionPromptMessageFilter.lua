-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.sessionPromptMessageFilter
-- Decompile time: 0.69 ms

local u0 = {"<system_reminder>.-</system_reminder>"}
return {
    shouldOptimisticallyDisplay = function(a1) -- Line: 5; upvalues: u0 (val); types: a1: string
        for i, j in u0 do
            if string.find(a1, j) ~= nil then
                return false
            end
        end

        return true
    end,
}