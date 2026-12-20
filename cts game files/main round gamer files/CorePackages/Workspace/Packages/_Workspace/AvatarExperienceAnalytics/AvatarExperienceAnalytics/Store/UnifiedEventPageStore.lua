-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Store.UnifiedEventPageStore
-- Decompile time: 2.88 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceAnalytics")).Parent
local GetLegacyNavigationStore = require(Parent.NavigationRodux).GetLegacyNavigationStore
local sendAXCounterV2 = require(script.Parent.Parent.sendAXCounterV2)
local u16 = nil

local function fallbackPageName() -- Line: 31; upvalues: GetLegacyNavigationStore (val)
    local success, err = pcall(function() -- Line: 32; upvalues: GetLegacyNavigationStore (upval)
        return GetLegacyNavigationStore(false).getCurrentLegacyRoute(false)
    end)

    if success and err ~= nil and #err ~= 0 then
        return err[#err].name
    end

    return nil
end

return {
    UNKNOWN = "Unknown",
    UNREGISTERED = "Unregistered",
    setPageProvider = function(a1) -- Line: 21; upvalues: u16 (ref); types: a1: function?
        u16 = a1
    end,
    getPageFields = function() -- Line: 42; upvalues: u16 (ref), sendAXCounterV2 (val), GetLegacyNavigationStore (val)
        local name
        local v1 = u16

        if v1 ~= nil then
            local success, err, v2 = pcall(v1)

            if not success then
                sendAXCounterV2(
                    "UnifiedEventPageResolutionFailed",
                    {Source = "provider"}
                )
            elseif err ~= nil then
                return {navigationPage = err, navigationOpaquePage = v2 or "Unknown"}
            end
        end

        local success_2, err_2 = pcall(function() -- Line: 32; upvalues: GetLegacyNavigationStore (upval)
            return GetLegacyNavigationStore(false).getCurrentLegacyRoute(false)
        end)

        if (if not success_2 then
            nil
        else
            if err_2 == nil then nil else if #err_2 ~= 0 then err_2[#err_2].name else nil)
            == nil then
            return {navigationPage = "Unknown", navigationOpaquePage = "Unknown"}
        end

        return {
            navigationPage = name,
            navigationOpaquePage = if v1 ~= nil then "Unknown" else "Unregistered",
        }
    end,
}