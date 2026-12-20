-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getTextBoundsAsync
-- Decompile time: 1.69 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local normalizeFontFace = require(Foundation.Utility.normalizeFontFace)
local TextService = (require(Foundation.Utility.Wrappers.Services)).TextService

return function(a1, a2, a3, a4)
    -- Line: 10
    -- upvalues: normalizeFontFace (val), TextService (val)
    -- types: a1: string, a3: number, a4: number?
    local v1 = normalizeFontFace(a2)

    if typeof(v1) ~= "Font" then
        return nil
    end

    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
    GetTextBoundsParams.Text = a1
    GetTextBoundsParams.Font = v1
    GetTextBoundsParams.Size = a3
    GetTextBoundsParams.Width = a4 or (1 / 0)
    local success, err = pcall(function() -- Line: 22; upvalues: TextService (upval), GetTextBoundsParams (val)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams)
    end)

    GetTextBoundsParams:Destroy()

    if success then
        return err
    end

    return nil
end