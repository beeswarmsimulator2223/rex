-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Common.getPioneerLeaveCopy
-- Decompile time: 1.50 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Constants = require(InExperienceSideSheet.Common.Constants)
local FFlagPioneerLeaveLogsOut = require(Parent.SharedFlags).FFlagPioneerLeaveLogsOut
local FFlagPioneerLogoutButtonLabel = require(InExperienceSideSheet.Flags).FFlagPioneerLogoutButtonLabel

return {
    getPioneerLeaveButtonKey = function(a1)
        -- Line: 11
        -- upvalues: FFlagPioneerLeaveLogsOut (val), Constants (val), FFlagPioneerLogoutButtonLabel (val)
        -- types: a1: boolean
        if a1 and not FFlagPioneerLeaveLogsOut then
            return Constants.LocalizationKeys.QuitButton
        end

        if FFlagPioneerLogoutButtonLabel and a1 and FFlagPioneerLeaveLogsOut then
            return Constants.LocalizationKeys.LogoutButton
        end

        return "CoreScripts.InGameMenu.LeaveGame"
    end,
    getPioneerLeaveConfirmationKey = function(a1)
        -- Line: 20
        -- upvalues: FFlagPioneerLeaveLogsOut (val), Constants (val), FFlagPioneerLogoutButtonLabel (val)
        -- types: a1: boolean
        if a1 and not FFlagPioneerLeaveLogsOut then
            return Constants.LocalizationKeys.QuitConfirmation
        end

        if FFlagPioneerLogoutButtonLabel and a1 and FFlagPioneerLeaveLogsOut then
            return Constants.LocalizationKeys.LogoutConfirmation
        end

        return "CoreScripts.InGameMenu.Prompt.ConfirmLeaveGame"
    end,
}