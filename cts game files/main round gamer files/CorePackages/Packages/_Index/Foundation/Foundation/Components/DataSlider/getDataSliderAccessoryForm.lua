-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DataSlider.getDataSliderAccessoryForm
-- Decompile time: 1.30 ms

local function getTrackWidth(a1, a2) -- Line: 28; types: a1: table, a2: boolean
    local hasIcon, iconWidth

    if not a1.isSides then
        return a1.width
    end

    local width = a1.width
    local v1 = nil
    local v2 = nil

    for i, j in a1.accessories, v1, v2 do
        hasIcon = j.hasIcon and (a2 or not j.hasText)
        iconWidth = if not hasIcon then j.textWidth else v3.iconWidth

        if iconWidth == nil then
            return nil
        end

        width = width - (iconWidth + v3.gap)
    end

    return width
end

return function(a1) -- Line: 53; upvalues: getTrackWidth (val); types: a1: table
    local v1 = getTrackWidth(a1, false)

    if v1 ~= nil and not (a1.textMinTrackWidth <= v1) then
        local v2 = getTrackWidth(a1, true)

        if v2 and a1.accessoryMinTrackWidth <= v2 then
            return "Icon"
        end

        return "Hidden"
    end

    return "Text"
end