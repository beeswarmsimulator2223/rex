-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.getOsInfo
-- Decompile time: 1.54 ms

local Parent = (script:FindFirstAncestor("ServerTriggeredModals")).Parent
local SystemInfoProtocol = (require(Parent.SystemInfoProtocol)).SystemInfoProtocol
local u10 = {[Enum.Platform.IOS] = "iOS", [Enum.Platform.Android] = "Android"}

return function() -- Line: 23; upvalues: u10 (val), SystemInfoProtocol (val)
    local v1 = u10[game:GetService("UserInputService"):GetPlatform()]

    if v1 == nil then
        return nil
    end

    local success, err = pcall(function() -- Line: 29; upvalues: SystemInfoProtocol (upval)
        return SystemInfoProtocol.default:getSystemInfo({SystemInfoProtocol.InfoNames.SYSTEM_VERSION})
    end)

    if success and typeof(err) == "table" then
        local v2
        local systemVersion = err.systemVersion

        if (if typeof(systemVersion) ~= "string" then nil else string.match(systemVersion, "^%s*(%d+)"))
            == nil then
            return nil
        end

        return {osName = v1, osMajorVersion = v2}
    end

    return nil
end