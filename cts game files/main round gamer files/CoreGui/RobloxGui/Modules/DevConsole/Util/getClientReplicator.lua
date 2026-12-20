-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Util.getClientReplicator
-- Decompile time: 0.54 ms

(game:GetService("CoreGui")):WaitForChild("RobloxGui")

local u9 = nil

return function() -- Line: 4; upvalues: u9 (ref)
    if u9 == nil then
        local v1 = game:FindService("NetworkClient")

        if v1 then
            u9 = v1:FindFirstChildOfClass("ClientReplicator")
        end
    end

    if u9 and u9:IsDescendantOf(game) then
        return u9
    end

    return nil
end