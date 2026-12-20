-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.BlackbirdUpsellImpressionTracker
-- Decompile time: 2.16 ms

local u5 = game:DefineFastInt("BlackbirdUpsellBannerMaxSessionImpressions", 50)
local MemStorageService = game:GetService("MemStorageService")
local u11 = {}

function u11.getImpressionCount() -- Line: 10; upvalues: MemStorageService (val)
    local success, err = pcall(function() -- Line: 11; upvalues: MemStorageService (upval)
        return MemStorageService:GetItem("BlackbirdUpsellBannerImpressionCount")
    end)

    if success and err and err ~= "" then
        return tonumber(err) or 0
    end

    return 0
end

function u11.incrementImpressionCount() -- Line: 20; upvalues: u11 (val), MemStorageService (val)
    local u2 = u11.getImpressionCount()
    pcall(function() -- Line: 22; upvalues: MemStorageService (upval), u2 (val)
        MemStorageService:SetItem("BlackbirdUpsellBannerImpressionCount", (tostring(u2 + 1)))
    end)
end

function u11.hasReachedMaxImpressions() -- Line: 27; upvalues: u5 (val), u11 (val)
    if u5 == 0 then
        return false
    end

    return u5 <= u11.getImpressionCount()
end

return u11