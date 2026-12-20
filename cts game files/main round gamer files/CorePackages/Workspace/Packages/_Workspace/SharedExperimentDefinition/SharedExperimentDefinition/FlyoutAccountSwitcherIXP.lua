-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedExperimentDefinition.SharedExperimentDefinition.FlyoutAccountSwitcherIXP
-- Decompile time: 2.32 ms

local Parent = script.Parent.Parent
local FFlagFlyoutKeepSwitchAccountBottomButton = require(Parent.SharedFlags).FFlagFlyoutKeepSwitchAccountBottomButton
local u12 = game:DefineFastFlag("EnableFlyoutUsernameAccountSwitcher", false)
local u18 = game:DefineFastFlag("FlyoutEnableSwitchAccountTooltip", false)
local u24 = game:DefineFastInt("FlyoutUsernameAccountSwitcherVariant", 0)

return {
    isUsernameAccountSwitcherEnabled = function() -- Line: 14; upvalues: u12 (val)
        return u12
    end,
    isSwitchAccountTooltipEnabled = function() -- Line: 18; upvalues: u12 (val), u18 (val)
        return u12 and u18
    end,
    isProfileHandleEnabled = function() -- Line: 23; upvalues: u12 (val), u24 (val)
        return u12 and u24 == 1
    end,
    isProfileIconButtonEnabled = function() -- Line: 28; upvalues: u12 (val), u24 (val)
        return u12 and u24 == 2
    end,
    isBottomButtonEnabled = function() -- Line: 33; upvalues: u12 (val), FFlagFlyoutKeepSwitchAccountBottomButton (val), u24 (val)
        if u12 and FFlagFlyoutKeepSwitchAccountBottomButton then
            return true
        end

        return not (u12 and u24 == 1) and not (u12 and u24 == 2)
    end,
    getClickSource = function() -- Line: 41; upvalues: u12 (val), u24 (val)
        if u12 and u24 == 1 then
            return "handle"
        end

        if u12 and u24 == 2 then
            return "icon_button"
        end

        return "bottom_button"
    end,
}