-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SwitchServer.SwitchServer.Utils.callTeleportSwitchServer
-- Decompile time: 0.66 ms

local TeleportService = game:GetService("TeleportService")
return function(a1) -- Line: 3; upvalues: TeleportService (val); types: a1: table?
    if a1 ~= nil then
        TeleportService:TeleportSwitchServer(a1)
        return
    end

    TeleportService:TeleportSwitchServer()
end