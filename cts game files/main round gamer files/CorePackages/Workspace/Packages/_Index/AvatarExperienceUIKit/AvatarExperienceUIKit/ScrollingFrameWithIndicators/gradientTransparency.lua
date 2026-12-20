-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ScrollingFrameWithIndicators.gradientTransparency
-- Decompile time: 2.08 ms

local function fitKeypoints(a1) -- Line: 6; types: a1: table
    local Value_2, v1, v2
    local v3 = {}

    for i, j in a1 do
        v1 = math.clamp(j.Time, 0, 1)
        Value_2 = j.Value
        v2 = v3[#v3]

        if v2 == nil then
            table.insert(v3, (NumberSequenceKeypoint.new(0, Value_2)))
        elseif v2.Time < v1 then
            table.insert(v3, (NumberSequenceKeypoint.new(v1, Value_2)))
        end
    end

    local v4 = v3[#v3]

    if v4 == nil then
        return {NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 1))}
    end

    if v4.Time < 1 then
        table.insert(v3, (NumberSequenceKeypoint.new(1, v4.Value)))
    end

    return v3
end

return {
    fittedGradientTransparency = function(a1, a2, a3) -- Line: 34; upvalues: fitKeypoints (val); types: a1: table, a2: number, a3: number
        local v1 = 1 - a3
        local v2 = math.clamp(v1 * a1[1], 0, 1)
        local v3 = math.clamp(v1 * a1[2], 0, 1)
        local v4 = a1[3]

        if v4 < 1 then
            return nil
        end

        local v5 = if not (v4 < a2) then a2 / v4 else 1
        local v6 = (if not (v2 > 0) then 0 else v5 * (v2 + 1))
            + (if not (v3 > 0) then 0 else v5 * (v3 + 1))

        if v6 > 1 then
            v5 = v5 / v6
        end

        local v7 = {}

        if not (v2 > 0) then
            table.insert(v7, (NumberSequenceKeypoint.new(0, 1)))
        else
            table.insert(v7, (NumberSequenceKeypoint.new(0, 1 - v2)))
            table.insert(v7, (NumberSequenceKeypoint.new(v5, 1 - v2)))
            table.insert(v7, (NumberSequenceKeypoint.new(v5 + v5 * v2, 1)))
        end

        if not (v3 > 0) then
            table.insert(v7, (NumberSequenceKeypoint.new(1, 1)))
        else
            table.insert(v7, (NumberSequenceKeypoint.new(1 - v5 * v3 - v5, 1)))
            table.insert(v7, (NumberSequenceKeypoint.new(1 - v5, 1 - v3)))
            table.insert(v7, (NumberSequenceKeypoint.new(1, 1 - v3)))
        end

        return NumberSequence.new((fitKeypoints(v7)))
    end,
}