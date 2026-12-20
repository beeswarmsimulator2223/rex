-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useFlyoutSwitchAccount
-- Decompile time: 1.98 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local FlyoutAccountSwitcherIXP = require(Parent.SharedExperimentDefinition).FlyoutAccountSwitcherIXP
local FlyoutAnalytics = require(FlyoutSidePanel.Analytics.FlyoutAnalytics)
local FFlagFlyoutKeepSwitchAccountBottomButton = (require(Parent.SharedFlags)).FFlagFlyoutKeepSwitchAccountBottomButton

return function(a1, a2)
    -- Line: 16
    -- upvalues: React (val), FlyoutAnalytics (val), FFlagFlyoutKeepSwitchAccountBottomButton (val)
    -- upvalues: FlyoutAccountSwitcherIXP (val)
    -- types: a1: function?, a2: function
    local u5 = React.useRef(nil)
    local v1 = {a2, a1}
    local u12 = React.useCallback(
        function(a1_2)
            -- Line: 19
            -- upvalues: u5 (val), a2 (val), FlyoutAnalytics (upval), FFlagFlyoutKeepSwitchAccountBottomButton (upval)
            -- upvalues: FlyoutAccountSwitcherIXP (upval), a1 (val)
            -- types: a1_2: string
            local current = u5.current

            if current then
                current()
            end

            a2()

            FlyoutAnalytics.onFlyoutSwitchAccountClicked({
                source = if not FFlagFlyoutKeepSwitchAccountBottomButton then
                    FlyoutAccountSwitcherIXP.getClickSource()
                else
                    a1_2,
            })

            if a1 then
                a1()
            end
        end,
        v1
    )
    local v2 = {u12}
    local v3 = React.useCallback(
        function() -- Line: 35; upvalues: u12 (val), FlyoutAccountSwitcherIXP (upval)
            u12(FlyoutAccountSwitcherIXP.getClickSource())
        end,
        v2
    )
    local v4 = {u12}
    v1 = React.useCallback(
        function() -- Line: 39; upvalues: u12 (val)
            u12("bottom_button")
        end,
        v4
    )

    return {
        onProfileActivated = if not a1 then nil else v3,
        onBottomButtonActivated = if not a1 then nil else v1,
        anchorRef = React.useRef(nil),
        dismissRef = u5,
    }
end