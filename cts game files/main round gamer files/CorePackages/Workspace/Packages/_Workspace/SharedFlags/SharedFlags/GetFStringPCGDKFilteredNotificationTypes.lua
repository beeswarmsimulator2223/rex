-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFStringPCGDKFilteredNotificationTypes
-- Decompile time: 4.09 ms

game:DefineFastString("PCGDKFilteredNotificationTypes", "ExperienceInvitation,SquadExperienceInvitation")
return function() -- Line: 3
    local v1
    local FastString = game:GetFastString("PCGDKFilteredNotificationTypes")

    if FastString == "" then
        return {}
    end

    local v2 = {}

    for i, v in ipairs((string.split(FastString, ","))) do
        v1 = v:match("^%s*(.-)%s*$")

        if v1 ~= "" then
            v2[v1] = true
        end
    end

    return v2
end