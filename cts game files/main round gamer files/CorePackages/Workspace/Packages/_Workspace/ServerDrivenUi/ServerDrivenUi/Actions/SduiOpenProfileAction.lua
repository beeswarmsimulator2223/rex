-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenProfileAction
-- Decompile time: 3.26 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: SduiErrorType (val), SduiActionType (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenProfile},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local profileId = actionParams.profileId

    if profileId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParam: profileId",
                propName = "profileId",
                name = SduiActionType.OpenProfile,
            },
            a3.appPage
        )
        return
    end

    local profileType = actionParams.profileType

    if profileType == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParam: profileType",
                propName = "profileType",
                name = SduiActionType.OpenProfile,
            },
            a3.appPage
        )
        return
    end

    local v1 = {
        name = AppPage.ProfilePlatform,
        detail = profileId,
        extraProps = {
            profileType = if profileType ~= "Group" then profileType else "Community",
            source = actionParams.source,
        },
    }

    if FFlagSignalsNavP3Dispatch then
        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
        return
    end

    a3.dependencies.dispatch(NavigateDown(v1))
end