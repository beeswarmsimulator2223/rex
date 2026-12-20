-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.RadarBands
-- Decompile time: 2.75 ms

local u0 = {}

function u0.bandIndex(a1) -- Line: 5
    if a1 and not (#a1 < 1) then
        return string.find("ABCDEFGHIJKLM", string.upper(a1), 1, true)
    end

    return nil
end

function u0.bandFromRange(a1) -- Line: 11
    if not a1 then
        return nil
    end

    if a1 >= 500 then
        return "A"
    end

    if a1 >= 250 then
        return "B"
    end

    if a1 >= 150 then
        return "C"
    end

    if a1 >= 80 then
        return "D"
    end

    if a1 >= 40 then
        return "E"
    end

    if a1 >= 25 then
        return "F"
    end

    if a1 >= 15 then
        return "G"
    end

    if a1 >= 8 then
        return "H"
    end

    if a1 >= 4 then
        return "I"
    end

    if a1 >= 1 then
        return "J"
    end

    if a1 >= 0.3 then
        return "K"
    end

    if a1 >= 0.1 then
        return "L"
    end

    return "M"
end

function u0.emitterBand(a1) -- Line: 28; upvalues: u0 (val)
    local Attribute = a1:GetAttribute("Band")

    if Attribute and #Attribute > 0 then
        return string.upper(Attribute)
    end

    return u0.bandFromRange(a1:GetAttribute("Range"))
end

function u0.parseMissileBandRange(a1) -- Line: 34
    if a1 and #a1 ~= 0 then
        local v1 = string.upper(a1)
        local v2, v3 = string.match(v1, "^([A-M])%s*%-%s*([A-M])$")

        if not v2 then
            v3 = (string.match(v1, "^([A-M])$"))
        end

        if not v2 then
            return nil
        end

        local v4 = if not v2 then
            nil
        else
            if not (#v2 < 1) then
                string.find("ABCDEFGHIJKLM", string.upper(v2), 1, true)
            else
                nil
        local v5 = if not v3 then
            nil
        else
            if not (#v3 < 1) then
                string.find("ABCDEFGHIJKLM", string.upper(v3), 1, true)
            else
                nil

        if v4 and v5 then
            if v5 < v4 then
                local v6 = v5
                v5 = v4
                v4 = v6
            end

            return v4, v5
        end

        return nil
    end

    return nil
end

function u0.matches(a1, a2) -- Line: 50; upvalues: u0 (val)
    local v1
    local v2, v3 = u0.parseMissileBandRange(a1)

    if not v2 then
        return true
    end

    local v4 = u0.emitterBand(a2)

    if not v4 then
        return false
    end

    if not (if not v4 then
        nil
    else
        if not (#v4 < 1) then
            string.find("ABCDEFGHIJKLM", string.upper(v4), 1, true)
        else
            nil) then
        return false
    end

    local v5 = false

    if v2 <= v1 then
        v5 = v1 <= v3
    end

    return v5
end

return u0