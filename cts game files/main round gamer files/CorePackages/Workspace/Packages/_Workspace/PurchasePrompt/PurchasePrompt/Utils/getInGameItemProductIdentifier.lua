-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getInGameItemProductIdentifier
-- Decompile time: 6.27 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
require(PurchasePrompt.types)

local u8 = {
    [Enum.InfoType.GamePass] = "GamePass",
    [Enum.InfoType.Product] = "DeveloperProduct",
}

return function(a1, a2) -- Line: 22; upvalues: u8 (val)
    local v1 = u8[a1]

    if v1 == nil or a2 == nil then
        return nil
    end

    local v2 = tostring(a2)

    if v2 == "" then
        return nil
    end

    return {namespace = v1, targetIdentifier = v2}
end