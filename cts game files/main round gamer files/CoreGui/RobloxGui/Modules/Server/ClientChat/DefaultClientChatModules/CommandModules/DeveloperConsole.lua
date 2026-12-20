-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.CommandModules.DeveloperConsole
-- Decompile time: 1.99 ms

local StarterGui = game:GetService("StarterGui")
local Util = require(script.Parent:WaitForChild("Util"))

function ProcessMessage(a1, a2, a3) -- Line: 9; upvalues: StarterGui (val)
    if string.sub(a1, 1, 8):lower() ~= "/console"
        and string.sub(a1, 1, 11):lower() ~= "/newconsole" then
        return false
    end

    local success, err = pcall(function() -- Line: 11; upvalues: StarterGui (upval)
        return StarterGui:GetCore("DevConsoleVisible")
    end)

    if success then
        local success_2, err_2 = pcall(function() -- Line: 13; upvalues: StarterGui (upval), err (val)
            StarterGui:SetCore("DevConsoleVisible", not err)
        end)

        if not success_2 and err_2 then
            print("Error making developer console visible: " .. err_2)
        end
    end

    return true
end

local v1 = {}
v1[Util.KEY_COMMAND_PROCESSOR_TYPE] = Util.COMPLETED_MESSAGE_PROCESSOR
v1[Util.KEY_PROCESSOR_FUNCTION] = ProcessMessage

return v1