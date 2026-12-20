-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.UIScaleOptions
-- Decompile time: 3.53 ms

local u0 = {}

function u0.get(a1) -- Line: 13
    local success, err = pcall(function() -- Line: 17; upvalues: a1 (val)
        return a1:GetUIScaleOptions()
    end)

    if success then
        return err
    end

    return nil
end

function u0.optionId(a1, a2) -- Line: 24; types: a1: number, a2: number
    return (("%*:%*"):format(a1, a2))
end

function u0.valueFromOption(a1, a2) -- Line: 28; types: a1: string, a2: table
    local v1, v2 = string.match(a1, "^(%d+):(%d+)$")
    local v3 = tonumber(v1)
    local v4 = tonumber(v2)

    if v3 and a2.enabled[v3] and a2.values[v3] == v4 then
        return v4
    end

    return nil
end

function u0.equal(a1, a2) -- Line: 37; types: a1: table, a2: table
    if a1.savedHundredths == a2.savedHundredths
        and a1.autoHundredths == a2.autoHundredths
        and a1.selectedIndex == a2.selectedIndex
        and a1.defaultIndex == a2.defaultIndex
        and #a1.values == #a2.values then
        for i, j in a1.values do
            if j == a2.values[i] and a1.enabled[i] == a2.enabled[i] then
                continue
            end

            return false
        end

        return true
    end

    return false
end

function u0.valueForMode(a1, a2) -- Line: 57; types: a1: table, a2: boolean
    if a2 == (a1.savedHundredths ~= 0) then
        return nil
    end

    if not a2 then
        return 0
    end

    local v1 = a1.values[a1.defaultIndex]

    if v1 and v1 > 0 then
        return v1
    end

    return nil
end

function u0.valueFromSlider(a1, a2, a3, a4)
    -- Line: 69
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: table, a4: table
    if a4.savedHundredths ~= 0
        and a1 == a2
        and a4.enabled[a1]
        and u0.equal(a3, a4)
        and a1 ~= a4.selectedIndex then
        return a4.values[a1]
    end

    return nil
end

return u0