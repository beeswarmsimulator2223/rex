-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getTextSizeOffset
-- Decompile time: 0.87 ms

local Foundation = script:FindFirstAncestor("Foundation")
local TextService = require(Foundation.Utility.Wrappers).Services.TextService
local noYield = require(Foundation.Utility.noYield)

return function() -- Line: 5; upvalues: noYield (val), TextService (val)
    return noYield(function(a1, a2) -- Line: 6; upvalues: TextService (upval)
        local u2 = a1 or 0
        local u8 = a2 or Font.fromEnum(Enum.Font.BuilderSans)
        local success, err = pcall(function() -- Line: 10; upvalues: TextService (upval), u2 (ref), u8 (ref)
            return TextService:GetTextSizeOffsetAsync(u2, u8)
        end)

        if not success then
            return nil
        end

        return err
    end)
end