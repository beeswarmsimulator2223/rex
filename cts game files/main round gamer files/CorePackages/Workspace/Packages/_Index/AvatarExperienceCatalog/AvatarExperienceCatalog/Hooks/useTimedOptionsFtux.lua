-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useTimedOptionsFtux
-- Decompile time: 3.59 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local SafeAppStorageService = require(Parent.AvatarExperienceCommon).Lib.SafeAppStorageService
local u21 = game:DefineFastFlag("AXTimedOptionsFtuxUseMemStorage", false)
local u27 = game:DefineFastFlag("AXDisableTimedOptionsFtux", false)

local function getStorage() -- Line: 21; upvalues: SafeAppStorageService (val), u21 (val), HttpService (val)
    local u5 = SafeAppStorageService.getItem("AXSlotBasedEditorCustomizeFtux", u21)

    if not u5 or u5 == "" then
        u5 = "{}"
    end

    local u6 = {}
    pcall(function() -- Line: 28; upvalues: u6 (ref), HttpService (upval), u5 (ref)
        u6 = HttpService:JSONDecode(u5)
    end)

    return u6
end

local function setStorage(a1)
    -- Line: 36
    -- upvalues: HttpService (val), SafeAppStorageService (val), u21 (val)
    -- types: a1: table
    pcall(function() -- Line: 37; upvalues: HttpService (upval), a1 (val), SafeAppStorageService (upval), u21 (upval)
        local v1 = HttpService:JSONEncode(a1)
        SafeAppStorageService.setItem("AXSlotBasedEditorCustomizeFtux", v1, u21)
        SafeAppStorageService.flush()
    end)
end

return function()
    -- Line: 44
    -- upvalues: u27 (val), getStorage (val), HttpService (val), SafeAppStorageService (val), u21 (val)
    return {
        shouldShow2OptionToolTipOnBuyActionBar = function() -- Line: 45; upvalues: u27 (upval), getStorage (upval)
            if u27 then
                return false
            end

            return not getStorage().hide2OptionToolTipOnBuyActionBar
        end,
        hide2OptionToolTipOnBuyActionBar = function()
            -- Line: 55
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u21 (upval)
            local u1 = getStorage()
            u1.hide2OptionToolTipOnBuyActionBar = true

            pcall(function()
                -- Line: 37
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u21 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXSlotBasedEditorCustomizeFtux", v1, u21)
                SafeAppStorageService.flush()
            end)
        end,
        shouldShow2OptionToolTipInCheckoutPage = function() -- Line: 62; upvalues: u27 (upval), getStorage (upval)
            if u27 then
                return false
            end

            return not getStorage().hide2OptionToolTipInCheckoutPage
        end,
        hide2OptionToolTipInCheckoutPage = function()
            -- Line: 72
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u21 (upval)
            local u1 = getStorage()
            u1.hide2OptionToolTipInCheckoutPage = true

            pcall(function()
                -- Line: 37
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u21 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXSlotBasedEditorCustomizeFtux", v1, u21)
                SafeAppStorageService.flush()
            end)
        end,
        shouldShow2OptionOfferPillTooltip = function() -- Line: 79; upvalues: u27 (upval), getStorage (upval)
            if u27 then
                return false
            end

            return not getStorage().hide2OptionOfferPillTooltip
        end,
        hide2OptionOfferPillTooltip = function()
            -- Line: 89
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u21 (upval)
            local u1 = getStorage()
            u1.hide2OptionOfferPillTooltip = true

            pcall(function()
                -- Line: 37
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u21 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXSlotBasedEditorCustomizeFtux", v1, u21)
                SafeAppStorageService.flush()
            end)
        end,
    }
end