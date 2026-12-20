-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.closeShopAndAvatarSwitcherOnSideSheet
-- Decompile time: 2.28 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local Service = require(Chrome.Service)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local getSideSheetVisibility = InExperienceSideSheet.getSideSheetVisibility
local u28 = {Constants.IN_EXPERIENCE_SHOP_ID, Constants.AVATAR_SWITCHER_ID}
local u31 = nil

return function()
    -- Line: 26
    -- upvalues: Service (val), Signals (val), getSideSheetVisibility (val), u28 (val), u31 (ref)
    local u7

    local function canToggleWindow(a1) -- Line: 27; upvalues: Service (upval); types: a1: string
        local v1 = Service:integrations()[a1]
        local components = if not v1 then nil else v1.components
        local v2 = false

        if components ~= nil then
            v2 = components.Window ~= nil
        end

        return v2
    end

    local function closeIfOpen(a1) -- Line: 33; upvalues: Service (upval); types: a1: string
        local v1 = Service:integrations()[a1]
        local components = if not v1 then nil else v1.components
        local v2 = false

        if components ~= nil then
            v2 = components.Window ~= nil
        end

        if v2 and Service:isWindowOpen(a1) then
            Service:toggleWindow(a1)
        end
    end

    local u5 = Signals.createEffect(function(a1)
        -- Line: 41
        -- upvalues: getSideSheetVisibility (upval), u28 (upval), Service (upval)
        local components, v1, v2

        if not getSideSheetVisibility(a1) then
            return
        end

        local v3 = nil
        local v4 = nil

        for i, j in u28, v3, v4 do
            v2 = Service:integrations()[j]
            components = if not v2 then nil else v2.components
            v1 = false

            if components ~= nil then
                v1 = components.Window ~= nil
            end

            if v1 and Service:isWindowOpen(j) then
                Service:toggleWindow(j)
            end
        end
    end)

    function u7() -- Line: 52; upvalues: u31 (upval), u7 (ref), u5 (val)
        if u31 == u7 then
            u31 = nil
        end

        u5()
    end

    u31 = u7

    return u7
end