-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getUnixTimestampSeconds
-- Decompile time: 0.41 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
return function(a1) -- Line: 9
    if typeof(a1) == "DateTime" then
        return a1.UnixTimestamp
    end

    if type(a1) == "table" and a1.GetUnixTimestamp ~= nil then
        return a1:GetUnixTimestamp()
    end

    return nil
end