-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.getAmpV2WizardRoutes
-- Decompile time: 1.47 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local AppPage = (require(Parent.RobloxAppEnums)).AppPage

require(Parent.Navigation)

return function() -- Line: 16; upvalues: AppPage (val), AmpV2Wizard (val)
    local v1 = {}
    local v2 = {}
    v2[AppPage.AmpV2Wizard] = {
        getScreen = function() -- Line: 20; upvalues: AmpV2Wizard (upval)
            return require(AmpV2Wizard.AmpV2WizardRoute)
        end,
        navigationOptions = {
            overlayEnabled = true,
            transparent = true,
            absorbInput = true,
            renderUnderlyingPage = true,
            disableBackButton = true,
            bottomTabBarHidden = true,
            sideTabBarHidden = false,
        },
    }
    v1[1] = v2

    return v1
end