-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.RobuxWidget
-- Decompile time: 3.50 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Service = require(Chrome.Service)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnableSideSheetRobuxWidget = require(Chrome.Flags.FFlagEnableSideSheetRobuxWidget)
local FFlagLogFreeTrialDotAndMenuItemClick = require(Chrome.Flags.FFlagLogFreeTrialDotAndMenuItemClick)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagHideHeaderForBuyRobuxInExperienceShop = SharedFlags.FFlagHideHeaderForBuyRobuxInExperienceShop
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior

local function isShopWindowOpen() -- Line: 23; upvalues: Service (val), Constants (val)
    local v1 = false

    if (Service:integrations())[Constants.IN_EXPERIENCE_SHOP_ID] ~= nil then
        v1 = Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) == true
    end

    return v1
end

local function openShop()
    -- Line: 28
    -- upvalues: Service (val), Constants (val), FFlagHideHeaderForBuyRobuxInExperienceShop (val)
    -- upvalues: InExperienceShop (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: FFlagLogFreeTrialDotAndMenuItemClick (val), Chrome (val)
    local v1

    if not Service:isIntegrationValid(Constants.IN_EXPERIENCE_SHOP_ID)
        and not FFlagHideHeaderForBuyRobuxInExperienceShop then
        if FFlagKeepSideSheetOpenBesideMenu then
            return false
        end

        return nil
    end

    if FFlagHideHeaderForBuyRobuxInExperienceShop then
        InExperienceShop.setOpenedFromBuyRobux(true)
    end

    if not FFlagKeepSideSheetOpenBesideMenu then
        v1 = Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)
    else
        v1 = false

        if (Service:integrations())[Constants.IN_EXPERIENCE_SHOP_ID] ~= nil then
            v1 = Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) == true
        end
    end

    if not v1 then
        InExperienceShop.requestOpenToRobuxTab()
    end

    if FFlagLogFreeTrialDotAndMenuItemClick then
        require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen).beginOutsideTrialIndicator()
    end

    Service:activate(Constants.IN_EXPERIENCE_SHOP_ID)

    if FFlagLogFreeTrialDotAndMenuItemClick then
        require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen).finishOutsideTrialIndicator()
    end

    if not FFlagKeepSideSheetOpenBesideMenu then
        return nil
    end

    local v2 = false

    if (Service:integrations())[Constants.IN_EXPERIENCE_SHOP_ID] ~= nil then
        v2 = Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) == true
    end

    return v2
end

local v1 = nil

if FFlagEnableSideSheetRobuxWidget and isSideSheetEnabled then
    v1 = Service:register({
        id = "RobuxWidget",
        label = "Feature.Catalog.Label.BuyRobux",
        activated = function() -- Line: 75
        end,
        initialAvailability = Service.AvailabilitySignal.Available,
        sideSheetPlacement = Chrome_2.Enums.SideSheetPlacement.ScrollableContentTop,
        sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.WindowBesideSheet,
        components = {
            Widget = function(a1)
                -- Line: 58
                -- upvalues: React (val), InExperienceSideSheet (val), FFlagKeepSideSheetOpenBesideMenu (val)
                -- upvalues: openShop (val)
                return React.createElement(
                    InExperienceSideSheet.RobuxWidget,
                    {
                        layoutOrder = a1.layoutOrder,
                        placement = a1.placement,
                        sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else a1.sideSheetOpenBehavior,
                        onBuyActivated = openShop,
                        firstIntegrationToFocusCallback = a1.firstIntegrationToFocusCallback,
                    }
                )
            end,
        },
    })
end

return v1 or {}