-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.TrialRedemptionErrorDialog.TrialRedemptionErrorDialogContainer
-- Decompile time: 1.75 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local ShopErrorDialog = require(InExperienceShop.Components.ShopErrorDialog)
local useTrialRedemptionErrorDialogViewModel = require(script.Parent.useTrialRedemptionErrorDialogViewModel)
local Provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider

local function FocusNavigableShopErrorDialog(a1)
    -- Line: 17
    -- upvalues: React (val), ReactFocusNavigation (val), Provider (val), ShopErrorDialog (val)
    local u5 = React.useMemo(
        function() -- Line: 18; upvalues: ReactFocusNavigation (upval)
            return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
        end,
        {}
    )
    local v1 = {u5}

    React.useEffect(
        function() -- Line: 22; upvalues: u5 (val)
            return function() -- Line: 23; upvalues: u5 (upval)
                u5:teardown()
            end
        end,
        v1
    )

    return React.createElement(
        ReactFocusNavigation.FocusNavigationContext.Provider,
        {value = u5},
        {
            Registry = React.createElement(
                Provider,
                nil,
                {Dialog = React.createElement(ShopErrorDialog, a1)}
            ),
        }
    )
end

return function()
    -- Line: 37
    -- upvalues: useTrialRedemptionErrorDialogViewModel (val), React (val), FocusNavigableShopErrorDialog (val)
    local v1 = useTrialRedemptionErrorDialogViewModel()

    if v1 == nil then
        return nil
    end

    return React.createElement(FocusNavigableShopErrorDialog, v1)
end