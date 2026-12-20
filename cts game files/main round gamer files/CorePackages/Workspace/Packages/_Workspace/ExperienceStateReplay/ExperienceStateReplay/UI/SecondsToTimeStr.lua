-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.SecondsToTimeStr
-- Decompile time: 0.92 ms

return {
    convertSecondsToTimeStr = function(a1) -- Line: 3; types: a1: number
        local v1 = math.round(a1) % 60
        local v2 = math.round(a1) // 60 % 60

        return (string.format("%02d", (math.round(a1)) // 60 // 60 // 24))
            .. ":" .. (string.format("%02d", v2)) .. ":" .. string.format("%02d", v1)
    end,
}