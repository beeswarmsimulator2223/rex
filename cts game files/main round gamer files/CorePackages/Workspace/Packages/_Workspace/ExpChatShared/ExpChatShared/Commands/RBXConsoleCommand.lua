-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.RBXConsoleCommand
-- Decompile time: 1.24 ms

local StarterGui = game:GetService("StarterGui")
require(script.Parent.types)

return {
    name = script.Name,
    alias = {"/console"},
    clientRun = function() -- Line: 7; upvalues: StarterGui (val)
        local success, err = pcall(function() -- Line: 8; upvalues: StarterGui (upval)
            return StarterGui:GetCore("DevConsoleVisible")
        end)

        if success then
            pcall(function() -- Line: 12; upvalues: StarterGui (upval), err (val)
                StarterGui:SetCore("DevConsoleVisible", not err)
            end)
        end

        return nil
    end,
}