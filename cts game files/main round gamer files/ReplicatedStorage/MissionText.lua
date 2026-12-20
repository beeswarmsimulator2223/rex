-- Script path: game:GetService("ReplicatedStorage").MissionText
-- Decompile time: 5.63 ms

local u0 = {}

function u0.comma(a1) -- Line: 3
    local v1, v2
    local v3 = tostring(a1)

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

function u0.escape(a1) -- Line: 15
    return (((tostring(a1):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
end

function u0.condition(a1, a2) -- Line: 19
    local v1 = tostring(a2)
    local v2 = v1:sub(1, 1) == "<"

    if a1 == "GunCaliber" then
        local v3 = if not v2 then "larger" else "smaller"
        return ((" with a %* or %* cannon"):format(v1:gsub("^[<>]=?", ""), v3))
    end

    if a1 == "TankType" then
        if v1 == "Tank Destroyer" then
            return " with a turretless tank"
        end

        return ((" with a %*"):format((v1:lower())))
    end

    if a1 == "ShellType" then
        return ((" with %* shells"):format(v1))
    end

    if a1 == "Speed" then
        return ((" while travelling more than %*"):format(v1))
    end

    if a1 == "Weight" then
        return ((" in a vehicle %* %*t"):format(if not v2 then "over" else "under", (v1:gsub("^[<>]=?", ""))))
    end

    if a1 == "Distance" then
        return ((" at least %* away"):format(v1))
    end

    warn("unable to parse daily quest", a1)

    return ""
end

function u0.describe(a1, a2) -- Line: 39; upvalues: u0 (val)
    local v1 = a1[1]
    local v2 = tonumber(a1[2]) or 0
    local v3 = u0.comma(v2)
    local v4 = not a2 and a1[3] and u0.condition(a1[3], a1[4]) or ""

    if v1 == "Cap" then
        return (("Capture %* points%*"):format(v3, v4))
    end

    if v1 == "Kill" then
        return (("Destroy %* player vehicles%*"):format(v3, v4))
    end

    if v1 == "BotKill" then
        return (("Destroy %* bot vehicles"):format(v3))
    end

    if v1 == "Assist" then
        return (("Assist in destroying %* player vehicles%*"):format(v3, v4))
    end

    if v1 == "Killstreak" then
        return (("Destroy %* player vehicles in a row%*"):format(v3, v4))
    end

    if v1 == "Multikill" then
        return (("Destroy %* player vehicles within 10s of each other%*"):format(u0.comma(v2 + 1), v4))
    end

    if v1 == "MVP" then
        return (("Get MVP %* time%*"):format(v3, if v2 ~= 1 then "s" else ""))
    end

    if v1 == "PveWin" then
        return (("Win %* PvE match%*"):format(v3, if v2 ~= 1 then "es" else ""))
    end

    if v1 == "Points" then
        return (("Earn %* points in PvP matches"):format(v3))
    end

    if v1 == "Scout" then
        return (("Scout %* players"):format(v3))
    end

    if v1 == "Repair" then
        return (("Help repair %* friendly vehicles"):format(v3))
    end

    return (tostring(v1))
end

return u0