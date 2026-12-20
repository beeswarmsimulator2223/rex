-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useMultiItemShoppingFtux
-- Decompile time: 5.05 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local SafeAppStorageService = require(Parent.AvatarExperienceCommon).Lib.SafeAppStorageService
local FFlagAXDisableMultiItemShoppingFtux = (require(Parent.AvatarExperienceFlags)).FFlagAXDisableMultiItemShoppingFtux
local u25 = game:DefineFastFlag("AXCatalogMultiItemShoppingFtuxUseMemStorage", false)
local u31 = game:DefineFastInt("AXCatalogMultiItemShoppingFtuxOtherPromptMaxCount", 3)

local function getStorage() -- Line: 27; upvalues: SafeAppStorageService (val), u25 (val), HttpService (val)
    local u5 = SafeAppStorageService.getItem("AXCatalogMultiItemShoppingFTUX", u25)

    if not u5 or u5 == "" then
        u5 = "{}"
    end

    local u6 = {}
    pcall(function() -- Line: 35; upvalues: u6 (ref), HttpService (upval), u5 (ref)
        u6 = HttpService:JSONDecode(u5)
    end)

    return u6
end

local function setStorage(a1)
    -- Line: 43
    -- upvalues: HttpService (val), SafeAppStorageService (val), u25 (val)
    -- types: a1: table
    pcall(function() -- Line: 44; upvalues: HttpService (upval), a1 (val), SafeAppStorageService (upval), u25 (upval)
        local v1 = HttpService:JSONEncode(a1)
        SafeAppStorageService.setItem("AXCatalogMultiItemShoppingFTUX", v1, u25)
        SafeAppStorageService.flush()
    end)
end

return function()
    -- Line: 55
    -- upvalues: FFlagAXDisableMultiItemShoppingFtux (val), getStorage (val), u31 (val), HttpService (val)
    -- upvalues: SafeAppStorageService (val), u25 (val)
    return {
        shouldShowTooltipOnCheckoutButton = function() -- Line: 56; upvalues: FFlagAXDisableMultiItemShoppingFtux (upval), getStorage (upval)
            if FFlagAXDisableMultiItemShoppingFtux then
                return false
            end

            return not getStorage().seenTooltipOnCheckoutButton
        end,
        shouldShowClearAllItemsPrompt = function() -- Line: 65; upvalues: FFlagAXDisableMultiItemShoppingFtux (upval), getStorage (upval), u31 (upval)
            if FFlagAXDisableMultiItemShoppingFtux then
                return false
            end

            local v1 = getStorage()
            local v2 = not v1.hideClearAllItemsPrompt

            if v2 then
                v2 = true

                if v1.clearAllItemsPromptCount ~= nil then
                    v2 = v1.clearAllItemsPromptCount < u31
                end
            end

            return v2
        end,
        shouldShowWearAvatarReplaceAllItemsPrompt = function() -- Line: 78; upvalues: FFlagAXDisableMultiItemShoppingFtux (upval), getStorage (upval), u31 (upval)
            if FFlagAXDisableMultiItemShoppingFtux then
                return false
            end

            local v1 = getStorage()
            local v2 = not v1.hideWearAvatarReplaceAllItemsPrompt

            if v2 then
                v2 = true

                if v1.wearAvatarReplaceAllItemsPromptCount ~= nil then
                    v2 = v1.wearAvatarReplaceAllItemsPromptCount < u31
                end
            end

            return v2
        end,
        setSeenTooltipOnCheckoutButton = function()
            -- Line: 100
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u25 (upval)
            local u1 = getStorage()
            u1.seenTooltipOnCheckoutButton = true

            pcall(function()
                -- Line: 44
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u25 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXCatalogMultiItemShoppingFTUX", v1, u25)
                SafeAppStorageService.flush()
            end)
        end,
        hideClearAllItemsPrompt = function()
            -- Line: 107
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u25 (upval)
            local u1 = getStorage()
            u1.hideClearAllItemsPrompt = true

            pcall(function()
                -- Line: 44
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u25 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXCatalogMultiItemShoppingFTUX", v1, u25)
                SafeAppStorageService.flush()
            end)
        end,
        incrementClearAllItemsPromptCount = function()
            -- Line: 114
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u25 (upval)
            local u1 = getStorage()
            u1.clearAllItemsPromptCount = if u1.clearAllItemsPromptCount ~= nil then
                u1.clearAllItemsPromptCount + 1
            else
                1

            pcall(function()
                -- Line: 44
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u25 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXCatalogMultiItemShoppingFTUX", v1, u25)
                SafeAppStorageService.flush()
            end)
        end,
        hideWearAvatarReplaceAllItemsPrompt = function()
            -- Line: 123
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u25 (upval)
            local u1 = getStorage()
            u1.hideWearAvatarReplaceAllItemsPrompt = true

            pcall(function()
                -- Line: 44
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u25 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXCatalogMultiItemShoppingFTUX", v1, u25)
                SafeAppStorageService.flush()
            end)
        end,
        incrementWearAvatarReplaceAllItemsPromptCount = function()
            -- Line: 130
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u25 (upval)
            local u1 = getStorage()
            u1.wearAvatarReplaceAllItemsPromptCount = if u1.wearAvatarReplaceAllItemsPromptCount ~= nil then
                u1.wearAvatarReplaceAllItemsPromptCount + 1
            else
                1

            pcall(function()
                -- Line: 44
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u25 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXCatalogMultiItemShoppingFTUX", v1, u25)
                SafeAppStorageService.flush()
            end)
        end,
        shouldShowItemReplacedOnAvatarPrompt = function() -- Line: 91; upvalues: FFlagAXDisableMultiItemShoppingFtux (upval), getStorage (upval)
            if FFlagAXDisableMultiItemShoppingFtux then
                return false
            end

            return not getStorage().seenItemReplacedOnAvatarPrompt
        end,
        setSeenItemReplaceOnAvatarPrompt = function()
            -- Line: 139
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u25 (upval)
            local u1 = getStorage()
            u1.seenItemReplacedOnAvatarPrompt = true

            pcall(function()
                -- Line: 44
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u25 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXCatalogMultiItemShoppingFTUX", v1, u25)
                SafeAppStorageService.flush()
            end)
        end,
    }
end