-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.ScrollablePartialPageModal.getMaxMiddleHeight
-- Decompile time: 1.74 ms

local function getButtonStackHeight(a1) -- Line: 26; types: a1: table?
    if a1 ~= nil and a1.buttons ~= nil then
        local v1 = #a1.buttons

        if v1 == 0 then
            return 0
        end

        local v2 = a1.buttonHeight or 36
        local marginBetween = a1.marginBetween

        return v1 * v2 + (v1 - 1) * (marginBetween or 12)
    end

    return 0
end

return {
    SCROLL_GAP = 12,
    getMaxMiddleHeight = function(a1, a2) -- Line: 41; types: a1: table, a2: number?
        local v1
        local buttonStackProps = a1.buttonStackProps

        if buttonStackProps == nil then
            v1 = 0
        elseif buttonStackProps.buttons ~= nil then
            local v2 = #buttonStackProps.buttons

            if v2 ~= 0 then
                local v3 = buttonStackProps.buttonHeight or 36
                local v4 = buttonStackProps.marginBetween or 12
                v1 = v2 * v3 + (v2 - 1) * v4
            else
                v1 = 0
            end
        else
            v1 = 0
        end

        return (math.max((a2 or a1.screenSize.Y) - (v1 + 72 + 24 + 12), 48))
    end,
}