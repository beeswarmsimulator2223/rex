-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.SduiOpenSocialProofUserListSheetAction
-- Decompile time: 5.22 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local gameConnectionsPlayedChipClicked = require(Parent.DiscoveryAnalytics).Events.gameConnectionsPlayedChipClicked
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: SduiErrorType (val), SduiActionType (val), Players (val), gameConnectionsPlayedChipClicked (val)
    -- upvalues: AppPage (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing action params",
                name = SduiActionType.OpenSocialProofUserListSheet,
            },
            a3.appPage
        )
        return
    end

    local userIds = actionParams.userIds

    if userIds ~= nil and typeof(userIds) == "table" then
        local v1
        local sheetTitle = actionParams.sheetTitle
        local universeId = actionParams.universeId
        local placeId = actionParams.placeId
        local totalConnections = actionParams.totalConnections
        local analyticsSource = actionParams.analyticsSource

        if universeId and placeId and totalConnections and analyticsSource then
            local LocalPlayer = Players.LocalPlayer and Players.LocalPlayer.UserId
            gameConnectionsPlayedChipClicked(
                {
                    uid = if not LocalPlayer then "" else tostring(LocalPlayer),
                    universeId = universeId,
                    placeId = placeId,
                    totalConnections = totalConnections,
                },
                analyticsSource
            )
        end

        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in userIds, v3, v4 do
            v1 = tonumber(if typeof(j) ~= "table" then j else j.userId)

            if v1 then
                table.insert(v2, v1)
            end
        end

        ;(a3.dependencies.getNavigation()).navigate(
            AppPage.SocialProofVerticalUserListSheet,
            {extraProps = {userIds = v2, title = sheetTitle}}
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing or invalid userIds",
            name = SduiActionType.OpenSocialProofUserListSheet,
        },
        a3.appPage
    )
end