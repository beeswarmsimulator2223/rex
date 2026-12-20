-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useAboutSectionHeight
-- Decompile time: 3.77 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local Responsive = require(Parent.Responsive)
local useTokens = Foundation.Hooks.useTokens
local useIsSpatial = Responsive.useIsSpatial
local usePreferredInput = Responsive.usePreferredInput

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: useTokens (val), useIsSpatial (val), usePreferredInput (val), Responsive (val), React (val)
    -- upvalues: GetTextSize (val)
    -- types: a1: string?, a2: number, a3: number
    local u4 = useTokens()
    local BodyMedium = u4.Typography.BodyMedium
    local v1 = useIsSpatial()
    local v2 = usePreferredInput() == Responsive.Input.Directional
    local u18 = v1 or v2
    local useMemo = React.useMemo
    local v3 = {
        a1,
        BodyMedium.FontSize,
        BodyMedium.Font,
        BodyMedium.LineHeight,
        a2,
        a3,
        u18,
        u4.Gap.XSmall,
    }
    local v4, v5 = useMemo(
        function()
            -- Line: 19
            -- upvalues: a1 (val), GetTextSize (upval), BodyMedium (val), u18 (val), a2 (val), u4 (val)
            local v1 = string.gsub(a1 or "", "[\r\n]+", " ")
            local Y = GetTextSize(
                v1,
                BodyMedium.FontSize,
                BodyMedium.Font,
                Vector2.new((1 / 0), (1 / 0)),
                {addTemporaryPadding = false}
            ).Y
            local v2 = BodyMedium.FontSize * ((if not u18 then 1 else 1.3) * BodyMedium.LineHeight)
                * 2

            if a1 and a1 ~= "" then
                local v3 = GetTextSize(
                    a1,
                    BodyMedium.FontSize,
                    BodyMedium.Font,
                    Vector2.new(a2, (1 / 0)),
                    {addTemporaryPadding = false}
                )
                local Y_2 = if not (v2 < v3.Y) then
                    v3.Y
                else
                    v2 + Y + u4.Gap.XSmall

                return Y_2, v2
            end

            return 0, v2
        end,
        v3
    )

    return v4, v5
end