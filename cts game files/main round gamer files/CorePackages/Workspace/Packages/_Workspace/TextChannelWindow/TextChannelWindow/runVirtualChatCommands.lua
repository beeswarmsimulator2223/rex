-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.runVirtualChatCommands
-- Decompile time: 3.78 ms

local Commands = require(script.Parent.Commands)
return function(a1, a2) -- Line: 11; upvalues: Commands (val); types: a1: string, a2: string
    local v1 = nil
    local v2 = nil

    for i, j in Commands, v1, v2 do
        for k, n in j.aliases do
            if v3 ~= n and string.find(v3, "^" .. n .. "%s") == nil then
                continue
            end

            return j.run(v3, v4)
        end
    end

    return nil
end