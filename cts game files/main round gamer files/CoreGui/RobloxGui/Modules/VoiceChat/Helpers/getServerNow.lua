-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Helpers.getServerNow
-- Decompile time: 0.83 ms

local CorePackages = game:GetService("CorePackages")
local MockableProxyServices = require(CorePackages.Workspace.Packages.MockableProxyServices)

return function() -- Line: 6; upvalues: MockableProxyServices (val)
    local success, err = pcall(function() -- Line: 7; upvalues: MockableProxyServices (upval)
        return MockableProxyServices.Workspace:GetServerTimeNow()
    end)

    if success then
        return err
    end

    return DateTime.now().UnixTimestamp
end