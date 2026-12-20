-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.SduiOpenExperienceLeaderboardSeeAllAction
-- Decompile time: 2.84 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local navigateToExperienceLeaderboardSeeAll = require(Parent.Leaderboards).navigateToExperienceLeaderboardSeeAll
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(a1, a2, a3, a4)
    -- Line: 17
    -- upvalues: SduiErrorType (val), SduiActionType (val), navigateToExperienceLeaderboardSeeAll (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParams",
                name = SduiActionType.OpenExperienceLeaderboardSeeAll,
            },
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if typeof(universeId) == "string" and universeId ~= "" then
        local initialTab = actionParams.initialTab

        if initialTab ~= nil and initialTab ~= "friends" and initialTab ~= "global" then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    propName = "initialTab",
                    name = SduiActionType.OpenExperienceLeaderboardSeeAll,
                    message = ("Unrecognized initialTab: %*"):format((tostring(initialTab))),
                },
                a3.appPage
            )

            initialTab = nil
        end

        navigateToExperienceLeaderboardSeeAll(a3.dependencies.getNavigation(), universeId, initialTab)

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "universeId",
            name = SduiActionType.OpenExperienceLeaderboardSeeAll,
            message = ("Invalid or missing universeId: %*"):format((tostring(universeId))),
        },
        a3.appPage
    )
end