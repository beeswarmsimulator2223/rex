-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.Utils.GetIcon
-- Decompile time: 3.83 ms

function getIconSrc(a1, a2) -- Line: 4; types: a1: string, a2: string
    return "rbxasset://textures/ui/VoiceChat/" .. (a2 and a2 .. "/" or "") .. a1 .. ".png"
end

return function(a1, a2, a3) -- Line: 9; types: a1: string, a2: string, a3: number?
    if a1 ~= "Unmuted" then
        return getIconSrc(a1, a2)
    end

    local v1 = math.floor(0.5 + 5 * (a3 or math.random())) * 20

    return a3 and getIconSrc("Unmuted" .. tostring(v1), a2) or getIconSrc("Blank", a2)
end