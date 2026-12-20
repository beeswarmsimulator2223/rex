-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getSettingsForMessage
-- Decompile time: 1.03 ms

return function(a1, a2) -- Line: 3
    local UserSpecificSettings = a1 and a1.UserSpecificSettings

    if a2 and UserSpecificSettings then
        if UserSpecificSettings[a2.userId] then
            return UserSpecificSettings[a2.userId]
        end

        if a2.partOrModel and UserSpecificSettings[a2.partOrModel:GetFullName()] then
            return UserSpecificSettings[a2.partOrModel:GetFullName()]
        end

        return a1
    end

    return a1
end