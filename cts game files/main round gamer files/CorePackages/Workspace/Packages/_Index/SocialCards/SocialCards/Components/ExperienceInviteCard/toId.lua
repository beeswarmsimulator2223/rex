-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.toId
-- Decompile time: 0.93 ms

return function(a1) -- Line: 2
    if typeof(a1) == "number" then
        if a1 > 0 and a1 == math.floor(a1) and a1 < 9007199254740992 then
            return (string.format("%d", a1))
        end

        return nil
    end

    if typeof(a1) ~= "string" then
        return nil
    end

    if string.match(a1, "^[1-9]%d*$") then
        return a1
    end

    return nil
end