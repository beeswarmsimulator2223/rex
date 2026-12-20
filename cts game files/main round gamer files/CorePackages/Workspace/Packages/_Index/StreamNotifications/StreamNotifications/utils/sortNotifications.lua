-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.utils.sortNotifications
-- Decompile time: 1.55 ms

local function u0(a1, a2) -- Line: 1
    if a1.eventDate ~= ""
        and a1.eventDate ~= nil
        and a2.eventDate ~= ""
        and a2.eventDate ~= nil then
        local v1 = DateTime.fromIsoDate(a1.eventDate) or nil
        local v2 = DateTime.fromIsoDate(a2.eventDate) or nil

        if v1 ~= nil and v2 ~= nil then
            return v2.UnixTimestampMillis < v1.UnixTimestampMillis
        end

        return true
    end

    return true
end

return function(a1) -- Line: 16; upvalues: u0 (val)
    local success, err = pcall(function() -- Line: 17; upvalues: a1 (val), u0 (upval)
        local v1 = table.clone(a1)
        table.sort(v1, u0)

        return v1
    end)

    if success then
        return err
    end

    return a1
end