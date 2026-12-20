-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getVoiceIndicatorIcon
-- Decompile time: 0.79 ms

return function(a1, a2, a3, a4) -- Line: 1
    if not a1 then
        return ""
    end

    if a2 ~= "Muted" and a2 ~= "LOCAL_MUTED" then
        if a2 == "Connecting" then
            return a1("Connecting", a4)
        end

        if a2 == "Inactive" then
            return a1("Unmuted0", a4)
        end

        if a2 == "Talking" then
            return a1("Unmuted" .. tostring(math.floor(0.5 + 5 * a3) * 20), a4)
        end

        return a1("Error", a4)
    end

    return a1("Muted", a4)
end