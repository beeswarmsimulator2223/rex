-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.parseIsoDateUnixMillis
-- Decompile time: 0.84 ms

return function(a1) -- Line: 2; types: a1: string?
    if a1 == nil then
        return nil
    end

    local success, err = pcall(DateTime.fromIsoDate, a1)

    if success and err ~= nil then
        return err.UnixTimestampMillis
    end

    return nil
end