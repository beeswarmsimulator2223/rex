-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.useFreeTrialNineDotActivityIndicator
-- Decompile time: 1.57 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useNineDotActivityIndicator = require(Chrome.ChromeShared.Hooks.useNineDotActivityIndicator)
local submitFreeTrialBlueDot = require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialBlueDot)

return function()
    -- Line: 20
    -- upvalues: SignalsReact (val), submitFreeTrialBlueDot (val), useNineDotActivityIndicator (val), React (val)
    local u4 = SignalsReact.useSignalState(submitFreeTrialBlueDot.isHamburgerBlueDotShowing)
    useNineDotActivityIndicator("free_trial_blue_dot", u4 == true)

    local v1 = {u4}
    React.useEffect(
        function() -- Line: 25; upvalues: u4 (val), submitFreeTrialBlueDot (upval)
            if u4 ~= true then
                return
            end

            submitFreeTrialBlueDot.reportMounted()
            submitFreeTrialBlueDot.reportViewed()
        end,
        v1
    )
end