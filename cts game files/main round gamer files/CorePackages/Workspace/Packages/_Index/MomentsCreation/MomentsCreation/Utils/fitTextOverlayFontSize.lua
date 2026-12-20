-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.fitTextOverlayFontSize
-- Decompile time: 2.08 ms

local TextService = game:GetService("TextService")

local function wrappedHeight(a1, a2, a3, a4)
    -- Line: 13
    -- upvalues: TextService (val)
    -- types: a1: string, a2: number, a4: number
    return TextService:GetTextSize(a1, a2, a3, (Vector2.new(a4, 1000000))).Y
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 17
    -- upvalues: TextService (val)
    -- types: a1: string, a3: number, a4: number, a5: number, a6: number
    if a1 ~= "" and not (a4 <= 0) and not (a5 <= 0) and not (a3 <= a6) then
        local v1

        if TextService:GetTextSize(a1, a3, a2, (Vector2.new(a4, 1000000))).Y <= a5 then
            return a3
        end

        local v2 = a6
        local v3 = a3
        local v4, v5, v6, v7 = a1, a2, a4, a5

        for i = 1, 8 do
            v1 = (v2 + v3) / 2

            if not (TextService:GetTextSize(v4, v1, v5, (Vector2.new(v6, 1000000))).Y <= v7) then
                v3 = v1
            else
                v2 = v1
            end
        end

        return v2
    end

    return a3
end