-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiLaunchExperienceAction
-- Decompile time: 10.35 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Cryo = require(Parent.Cryo)
local LaunchGame = require(Parent.GameLaunch).LaunchGame
local FFlagDeferInExperienceRbxmDownload = require(Parent.SharedFlags).FFlagDeferInExperienceRbxmDownload
local SduiSharedContent = require(Parent.SduiSharedContent)
local FFlagLuaAppFixLaunchGameSourceParam = require(Parent.SharedFlags).FFlagLuaAppFixLaunchGameSourceParam
local FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch = require(Parent.SharedFlags).FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch
local FFlagSduiActionsInheritPageSource = require(Parent.SharedFlags).FFlagSduiActionsInheritPageSource
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local sduiReportGamePlayIntent = SduiSharedContent.sduiReportGamePlayIntent
local LaunchUnlessNotPlayable = require(Parent.GamePlayButton).LaunchUnlessNotPlayable
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local executeAction = SduiCoreSystem.executeAction
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local LaunchExperience = SduiActionType.LaunchExperience

local function launchExperience(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 40
    -- upvalues: sduiReportGamePlayIntent (val), FFlagLuaAppFixLaunchGameSourceParam (val), LaunchGame (val)
    -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (val)
    -- types: a1: string, a2: string?, a3: string?, a4: table?, a7: boolean?
    sduiReportGamePlayIntent({
        sduiContext = a6,
        analyticsContext = a5,
        universeId = tostring(a2 or ""),
        placeId = a1,
    })

    if FFlagLuaAppFixLaunchGameSourceParam then
        LaunchGame(a1, nil, a4, nil, a3, nil, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a7)
        return
    end

    LaunchGame(a1, a3, a4, nil, nil, nil, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a7)
end

return function(a1, a2, a3, a4)
    -- Line: 79
    -- upvalues: SduiErrorType (val), LaunchExperience (val), FFlagSduiActionsInheritPageSource (val)
    -- upvalues: getActionTelemetryFieldValue (val), FFlagLuaAppPlayButtonShowedMaturityRating (val)
    -- upvalues: FFlagDeferInExperienceRbxmDownload (val), Cryo (val)
    -- upvalues: FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch (val), launchExperience (val)
    -- upvalues: SduiActionType (val), executeAction (val), LaunchUnlessNotPlayable (val)
    -- upvalues: sduiReportGamePlayIntent (val), FFlagLuaAppFixLaunchGameSourceParam (val), LaunchGame (val)
    -- types: a4: userdata?
    local actionParams

    if not a1 then
        actionParams = nil
    else
        actionParams = a1.actionParams

        if not actionParams then
            actionParams = nil
        end
    end

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = LaunchExperience},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local placeId = actionParams.placeId

    if placeId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing placeId", propName = "placeId", name = LaunchExperience},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId
    local launchSource = actionParams.launchSource

    if FFlagSduiActionsInheritPageSource then
        if launchSource == nil or launchSource == "" then
            local v1 = getActionTelemetryFieldValue(a1, a2, "launchSource")

            if v1 == nil or v1 == "" then
                v1 = getActionTelemetryFieldValue(a1, a2, "channel")
            end

            launchSource = if v1 == nil or v1 == "" then nil else tostring(v1)
        end
    end

    local experienceJoinData = actionParams.experienceJoinData
    local hasShownCompleteIarcRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then
        nil
    else
        actionParams.hasShownCompleteIarcRating

    if FFlagDeferInExperienceRbxmDownload then
        experienceJoinData = Cryo.Dictionary.join(
            experienceJoinData or {},
            {universeId = universeId}
        )
    end

    if not FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch then
        sduiReportGamePlayIntent({
            sduiContext = a3,
            analyticsContext = a2,
            universeId = tostring(universeId or ""),
            placeId = placeId,
        })

        if not FFlagLuaAppFixLaunchGameSourceParam then
            LaunchGame(placeId, launchSource, experienceJoinData, nil, nil, nil, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else hasShownCompleteIarcRating)
        else
            LaunchGame(placeId, nil, experienceJoinData, nil, launchSource, nil, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else hasShownCompleteIarcRating)
        end

        return
    end

    if actionParams.checkPlayabilityBeforeLaunch ~= true then
        launchExperience(placeId, universeId, launchSource, experienceJoinData, a2, a3, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else hasShownCompleteIarcRating)
        return
    end

    if universeId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing universeId for checkPlayabilityBeforeLaunch",
                propName = "universeId",
                name = LaunchExperience,
            },
            a3.appPage
        )

        launchExperience(placeId, universeId, launchSource, experienceJoinData, a2, a3, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else hasShownCompleteIarcRating)

        return
    end

    local dependencies_4 = a3.dependencies

    if dependencies_4.networking ~= nil then
        dependencies_4.dispatch(
            LaunchUnlessNotPlayable(
                dependencies_4.networking,
                tostring(universeId),
                function()
                    -- Line: 128
                    -- upvalues: launchExperience (upval), placeId (val), universeId (val), launchSource (ref)
                    -- upvalues: experienceJoinData (ref), a2 (val), a3 (val)
                    -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (upval), hasShownCompleteIarcRating (val)
                    launchExperience(placeId, universeId, launchSource, experienceJoinData, a2, a3, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else hasShownCompleteIarcRating)
                end,
                function()
                    -- Line: 160
                    -- upvalues: SduiActionType (upval), actionParams (val), executeAction (upval), a2 (val), a3 (val)
                    local v1 = {actionType = SduiActionType.OpenGameDetails, actionParams = actionParams}
                    executeAction(v1, a2, a3)
                end
            )
        )
        return
    end

    dependencies_4.logger.reportError(
        SduiErrorType.GetNilDependencies,
        {
            message = "checkPlayabilityBeforeLaunch requires networking dependency",
            name = LaunchExperience,
        },
        a3.appPage
    )

    launchExperience(placeId, universeId, launchSource, experienceJoinData, a2, a3, if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else hasShownCompleteIarcRating)
end