-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.ShopWindowLayout
-- Decompile time: 4.03 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Service = require(Chrome.Service)
local ViewportUtil = require(Chrome.ChromeShared.Service.ViewportUtil)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local FFlagCenterInExperienceShopWindow = require(CorePackages.Workspace.Packages.InExperienceShop.FFlagCenterInExperienceShopWindow)
local FFlagLogFreeTrialDotAndMenuItemClick = require(Chrome.Flags.FFlagLogFreeTrialDotAndMenuItemClick)
local u38 = false

local function getCenteredShopWindowPosition() -- Line: 21; upvalues: ViewportUtil (val), GuiService (val)
    local v1 = ViewportUtil.screenSize:get()
    local Y = GuiService.TopbarInset.Max.Y
    local v2 = v1.Y - Y
    local v3 = true

    if not (v1.X < 844) then
        v3 = v2 < 754
    end

    return UDim2.fromOffset((v1.X - (if not v3 then math.min(844, v1.X) else v1.X)) / 2, Y + (v2 - (if not v3 then math.min(754, v2) else v2)) / 2)
end

local function applyInitialWindowPositionIfNeeded()
    -- Line: 35
    -- upvalues: FFlagCenterInExperienceShopWindow (val), u38 (ref), Service (val), Constants (val)
    -- upvalues: getCenteredShopWindowPosition (val)
    if FFlagCenterInExperienceShopWindow and not u38 then
        Service:updateWindowPosition(Constants.IN_EXPERIENCE_SHOP_ID, (getCenteredShopWindowPosition()))

        u38 = true
    end
end

return {
    MAX_WINDOW_WIDTH = 844,
    MAX_WINDOW_HEIGHT = 754,
    getCenteredShopWindowPosition = getCenteredShopWindowPosition,
    getStartingWindowPosition = function() -- Line: 43; upvalues: FFlagCenterInExperienceShopWindow (val), getCenteredShopWindowPosition (val)
        if FFlagCenterInExperienceShopWindow then
            return getCenteredShopWindowPosition()
        end

        return nil
    end,
    toggleInExperienceShopWindow = function()
        -- Line: 50
        -- upvalues: Service (val), Constants (val), FFlagCenterInExperienceShopWindow (val), u38 (ref)
        -- upvalues: getCenteredShopWindowPosition (val)
        if not Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)
            and FFlagCenterInExperienceShopWindow
            and not u38 then
            Service:updateWindowPosition(Constants.IN_EXPERIENCE_SHOP_ID, (getCenteredShopWindowPosition()))

            u38 = true
        end

        Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
    end,
    openInExperienceShopWindow = function()
        -- Line: 61
        -- upvalues: Constants (val), Service (val), FFlagLogFreeTrialDotAndMenuItemClick (val)
        -- upvalues: FFlagCenterInExperienceShopWindow (val), u38 (ref), getCenteredShopWindowPosition (val)
        local IN_EXPERIENCE_SHOP_ID = Constants.IN_EXPERIENCE_SHOP_ID

        if Service:isWindowOpen(IN_EXPERIENCE_SHOP_ID) then
            return
        end

        if Service:isIntegrationValid(IN_EXPERIENCE_SHOP_ID) then
            if FFlagLogFreeTrialDotAndMenuItemClick then
                require(script.Parent.trialIndicatorShopOpen).beginOutsideTrialIndicator()
            end

            Service:activate(IN_EXPERIENCE_SHOP_ID)

            if FFlagLogFreeTrialDotAndMenuItemClick then
                require(script.Parent.trialIndicatorShopOpen).finishOutsideTrialIndicator()
            end

            return
        end

        if not Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)
            and FFlagCenterInExperienceShopWindow
            and not u38 then
            Service:updateWindowPosition(Constants.IN_EXPERIENCE_SHOP_ID, (getCenteredShopWindowPosition()))

            u38 = true
        end

        Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
    end,
}