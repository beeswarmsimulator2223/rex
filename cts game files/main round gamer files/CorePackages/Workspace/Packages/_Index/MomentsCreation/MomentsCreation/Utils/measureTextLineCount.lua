-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.measureTextLineCount
-- Decompile time: 1.12 ms

local TextService = game:GetService("TextService")
return function(a1, a2, a3, a4, a5)
    -- Line: 9
    -- upvalues: TextService (val)
    -- types: a1: string, a2: number, a3: number, a5: number
    if a1 ~= "" and not (a2 <= 0) then
        local v1 = Vector2.new(a2, (1 / 0))
        local Y = TextService:GetTextSize("M", a3, a4, v1).Y

        if Y <= 0 then
            return 1
        end

        return (math.clamp(math.ceil((TextService:GetTextSize(a1, a3, a4, v1)).Y / Y), 1, a5))
    end

    return 1
end