-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.StatusIndicator.getStatusIndicatorSize
-- Decompile time: 1.21 ms

local Foundation = script:FindFirstAncestor("Foundation")
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)

require(Foundation.Providers.Style.Tokens)

return function(a1, a2, a3) -- Line: 10; upvalues: StatusIndicatorSize (val); types: a3: boolean
    if a2 ~= StatusIndicatorSize.Large and a2 ~= StatusIndicatorSize.Pictogram then
        if a3 then
            return a1.Size.Size_400
        end

        if a2 == StatusIndicatorSize.Medium then
            return a1.Size.Size_250
        end

        if a2 == StatusIndicatorSize.Small then
            return a1.Size.Size_200
        end

        if a2 == StatusIndicatorSize.XXSmall then
            return a1.Size.Size_100
        end

        return a1.Size.Size_150
    end

    return a1.Size.Size_500
end