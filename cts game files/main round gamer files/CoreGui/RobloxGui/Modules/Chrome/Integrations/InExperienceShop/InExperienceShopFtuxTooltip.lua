-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.InExperienceShopFtuxTooltip
-- Decompile time: 1.78 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Service = require(Chrome.Service)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local useMappedSignal = require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
local CommonFtuxTooltip = require(Chrome.Integrations.CommonFtuxTooltip)
local u34 = game:DefineFastInt("InExperienceShopTooltipPriority", 3500)
local u40 = game:DefineFastString("InExperienceShopTooltipStorageKey", "InExperienceShopTooltipStorageKey")
local u46 = game:DefineFastInt("InExperienceShopTooltipShowDelay", 1000)
local u52 = game:DefineFastInt("InExperienceShopTooltipDismissDelay", 7000)

return function(a1)
    -- Line: 20
    -- upvalues: Service (val), Constants (val), useMappedSignal (val), CommonFtuxTooltip (val), u34 (val), u40 (val)
    -- upvalues: u46 (val), u52 (val)
    -- types: a1: table
    local v1 = Service:integrations()[Constants.IN_EXPERIENCE_SHOP_ID]
    return useMappedSignal(if not v1 then nil else v1.availability)
        == Service.AvailabilitySignal.Available
        and CommonFtuxTooltip({
            id = "IN_EXPERIENCE_SHOP_TOOLTIP",
            headerKey = "CoreScripts.FTUX.Heading.InExperienceShop",
            bodyKey = "CoreScripts.FTUX.Label.InExperienceShopDescription",
            priority = u34,
            isIconVisible = a1.visible,
            localStorageKey = u40,
            showDelay = u46,
            dismissDelay = u52,
        })
end