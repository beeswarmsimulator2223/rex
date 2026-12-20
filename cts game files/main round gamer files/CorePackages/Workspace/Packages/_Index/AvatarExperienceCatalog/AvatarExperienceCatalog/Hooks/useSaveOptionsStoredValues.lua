-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useSaveOptionsStoredValues
-- Decompile time: 2.49 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local SafeAppStorageService = require(Parent.AvatarExperienceCommon).Lib.SafeAppStorageService
local u21 = game:DefineFastFlag("AXCatalogSaveOptionsUseMemStorage", false)

local function getStorage() -- Line: 18; upvalues: SafeAppStorageService (val), u21 (val), HttpService (val)
    local u5 = SafeAppStorageService.getItem("AXCatalogCheckoutPageSaveOptionValues", u21)

    if not u5 or u5 == "" then
        u5 = "{}"
    end

    local u6 = {}
    pcall(function() -- Line: 25; upvalues: u6 (ref), HttpService (upval), u5 (ref)
        u6 = HttpService:JSONDecode(u5)
    end)

    return u6
end

local function setStorage(a1)
    -- Line: 32
    -- upvalues: HttpService (val), SafeAppStorageService (val), u21 (val)
    -- types: a1: table
    pcall(function() -- Line: 33; upvalues: HttpService (upval), a1 (val), SafeAppStorageService (upval), u21 (upval)
        local v1 = HttpService:JSONEncode(a1)
        SafeAppStorageService.setItem("AXCatalogCheckoutPageSaveOptionValues", v1, u21)
        SafeAppStorageService.flush()
    end)
end

return function() -- Line: 40; upvalues: getStorage (val), HttpService (val), SafeAppStorageService (val), u21 (val)
    return {
        setWearAfterPurchase = function(a1)
            -- Line: 58
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u21 (upval)
            -- types: a1: boolean
            local u2 = getStorage()
            u2.wearAfterPurchase = a1

            pcall(function()
                -- Line: 33
                -- upvalues: HttpService (upval), u2 (val), SafeAppStorageService (upval), u21 (upval)
                local v1 = HttpService:JSONEncode(u2)
                SafeAppStorageService.setItem("AXCatalogCheckoutPageSaveOptionValues", v1, u21)
                SafeAppStorageService.flush()
            end)
        end,
        getWearAfterPurchase = function() -- Line: 41; upvalues: getStorage (upval)
            local v1 = getStorage()

            if v1.wearAfterPurchase == nil then
                return true
            end

            return v1.wearAfterPurchase
        end,
        setAddToAvatars = function(a1)
            -- Line: 64
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u21 (upval)
            -- types: a1: boolean
            local u2 = getStorage()
            u2.addToAvatars = a1

            pcall(function()
                -- Line: 33
                -- upvalues: HttpService (upval), u2 (val), SafeAppStorageService (upval), u21 (upval)
                local v1 = HttpService:JSONEncode(u2)
                SafeAppStorageService.setItem("AXCatalogCheckoutPageSaveOptionValues", v1, u21)
                SafeAppStorageService.flush()
            end)
        end,
        getAddToAvatars = function() -- Line: 50; upvalues: getStorage (upval)
            local v1 = getStorage()

            if v1.addToAvatars == nil then
                return true
            end

            return v1.addToAvatars
        end,
    }
end