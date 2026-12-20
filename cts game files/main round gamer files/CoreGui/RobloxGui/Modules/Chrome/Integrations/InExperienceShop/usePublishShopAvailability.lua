-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.usePublishShopAvailability
-- Decompile time: 1.73 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local InExperienceOffers = require(CorePackages.Workspace.Packages.InExperienceOffers)
local useMappedSignal = require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
local Service = require(Chrome.Service)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local getOffersStore = InExperienceOffers.getOffersStore

return function()
    -- Line: 29
    -- upvalues: Service (val), Constants (val), useMappedSignal (val), React (val), getOffersStore (val)
    local v1 = (Service:integrations())[Constants.IN_EXPERIENCE_SHOP_ID]
    local u17 = useMappedSignal(if not v1 then nil else v1.availability)
        == Service.AvailabilitySignal.Available
    local v2 = {u17}

    React.useEffect(
        function() -- Line: 35; upvalues: getOffersStore (upval), u17 (val)
            getOffersStore(false).setIsShopAvailable(u17)
        end,
        v2
    )
end