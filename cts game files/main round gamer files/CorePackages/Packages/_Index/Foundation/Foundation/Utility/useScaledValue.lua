-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useScaledValue
-- Decompile time: 1.02 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Logger = require(Foundation.Utility.Logger)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1) -- Line: 6; upvalues: useTokens (val), Logger (val); types: a1: number
    local v1 = useTokens()
    local v2 = a1 * v1.Config.UI.Scale

    if v2 <= v1.Size.Size_3000 then
        Logger:warning("useScaledValue should be used for values larger than Size tokens. For smaller values, please align to a Size or derivative token.")
    end

    return v2
end