-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.Acp.getDefaultAuthHeaders
-- Decompile time: 0.74 ms

local Players = game:GetService("Players")
return function() -- Line: 9; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer == nil then
        return {}
    end

    local v1 = tostring(LocalPlayer.UserId)

    return {["X-Roblox-User-Id"] = v1, ["Robloxctx-authenticated-userid"] = v1}
end