-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.useFreeTrialChipHostViewModel
-- Decompile time: 1.82 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local FreeTrialTopBarSlot = if not InExperienceShop.FFlagEnableFreeTrialTopBarChip then
    nil
else
    InExperienceShop.FreeTrialTopBarSlot
local Chrome = script.Parent.Parent.Parent.Parent.Chrome
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled

require(script.Parent.FreeTrialChipHostView)

local function openInExperienceShop() -- Line: 28; upvalues: Enabled (val), InExperienceShop (val), Chrome (val)
    if not Enabled() then
        return
    end

    if InExperienceShop.FFlagCenterInExperienceShopWindow then
        require(Chrome.Integrations.InExperienceShop.ShopWindowLayout).toggleInExperienceShopWindow()
        return
    end

    local Constants = require(Chrome.ChromeShared.Unibar.Constants)
    ;(require(Chrome.Service)):toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
end

return function(a1)
    -- Line: 40
    -- upvalues: React (val), FreeTrialTopBarSlot (val), openInExperienceShop (val)
    -- types: a1: table
    local u4, u5 = React.useState(nil)
    local v1 = FreeTrialTopBarSlot

    if v1 == nil then
        return nil
    end

    return {
        position = a1.position,
        size = a1.size,
        zIndex = if a1.zIndex == nil then 100 else a1.zIndex,
        visible = a1.visible,
        maxWidth = u4,
        onAbsoluteSizeChanged = function(a1) -- Line: 53; upvalues: u4 (val), u5 (val); types: a1: userdata
            local X = a1.AbsoluteSize.X

            if X > 0 and X ~= u4 then
                u5(X)
            end
        end,
        onActivated = openInExperienceShop,
        slot = v1,
    }
end