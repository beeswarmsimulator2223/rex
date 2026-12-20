-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Players.PlayerModalSelectorMenuConfig
-- Decompile time: 2.16 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local VerifiedBadges = require(CorePackages.Workspace.Packages.VerifiedBadges)
local UserLib = require(CorePackages.Workspace.Packages.UserLib)

require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)
local InExperienceCapabilities = require(CorePackages.Workspace.Packages.InExperienceCapabilities).InExperienceCapabilities

return {
    componentType = "modalSelector",
    fieldLabel = "WhichPerson",
    componentName = "PlayerSelector",
    getIsVisible = function(a1) -- Line: 13
        return true
    end,
    getMenuItems = function(a1)
        -- Line: 16
        -- upvalues: Cryo (val), UserLib (val), VerifiedBadges (val), InExperienceCapabilities (val)
        return (Cryo.List.map(
            a1.playerObjects,
            function(a1)
                -- Line: 17
                -- upvalues: UserLib (upval), VerifiedBadges (upval), InExperienceCapabilities (upval)
                return {
                    label = a1.DisplayName
                        .. (if not UserLib.Utils.isPlayerVerified(a1) then
                            ""
                        else
                            VerifiedBadges.emoji.verified),
                    subLabel = if not InExperienceCapabilities.canDisplayPeoplesUsernames then
                        nil
                    else
                        "[@" .. a1.Name .. "]",
                    identifier = a1.Name,
                }
            end
        ))
    end,
    getSelectedValue = function(a1) -- Line: 31; upvalues: InExperienceCapabilities (val)
        local allegedAbuser = a1.allegedAbuser

        if not allegedAbuser then
            return nil
        end

        local DisplayName = allegedAbuser.DisplayName
        local Name = allegedAbuser.Name

        return DisplayName
            .. (if not InExperienceCapabilities.canDisplayPeoplesUsernames then
                ""
            else
                "[@" .. Name .. "]")
    end,
    onUpdateSelectedOption = function(a1, a2, a3, a4) -- Line: 42; upvalues: Constants (val)
        if a1.identifier then
            local UserId

            for i, j in a2.playerObjects do
                if a1.identifier == j.Name then
                    UserId = j.UserId
                    a4.analyticsDispatch({type = Constants.AnalyticsActions.IncrementPersonChanged})

                    a3({
                        type = Constants.PlayerMenuActions.UpdateAbuser,
                        abuseId = UserId,
                        abuser = j,
                    })
                end
            end
        end
    end,
}