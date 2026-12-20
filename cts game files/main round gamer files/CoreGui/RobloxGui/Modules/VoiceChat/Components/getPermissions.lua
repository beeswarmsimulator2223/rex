-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Components.getPermissions
-- Decompile time: 1.11 ms

local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local getCamMicPermissions = require(Modules.Settings.getCamMicPermissions)
local CorePackages = game:GetService("CorePackages")
local default = require(CorePackages.Workspace.Packages.PermissionsProtocol).PermissionsProtocol.default

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: default (val), getCamMicPermissions (val)
    -- types: a2: string?, a3: boolean?
    local v1 = nil

    if a2 then
        if a2 == "camera" then
            v1 = {default.Permissions.CAMERA_ACCESS}
        elseif a2 == "microphone" then
            v1 = {default.Permissions.MICROPHONE_ACCESS}
        end
    end

    getCamMicPermissions(
        function(a1_2) -- Line: 24; upvalues: a1 (val)
            a1(a1_2.hasCameraPermissions, a1_2.hasMicPermissions)
        end,
        v1,
        a3,
        "ExperienceChat.getPermissions"
    )
end