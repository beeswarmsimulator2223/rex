-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenSeeAllAction
-- Decompile time: 2.82 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: SduiErrorType (val), SduiActionType (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenSeeAll},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local v1 = tostring(actionParams.collectionId)

    if v1 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "collectionId",
                name = SduiActionType.OpenSeeAll,
                message = ("Missing collectionId: %*"):format(v1),
            },
            a3.appPage
        )
        return
    end

    local collectionPosition = actionParams.collectionPosition
    local v2 = a3.appPage == "Home"

    a3.dependencies.gameAnalytics.reportSeeAllWithId(v1, actionParams.gameSetTargetId, collectionPosition)

    local v3 = {
        name = AppPage.GamesList,
        detail = v1,
        extraProps = {
            sortPageId = tostring(v1),
            sortName = v1,
            pageContext = a3.appPage,
            isOmni = v2,
            sortIndex = if not v2 then nil else tonumber(collectionPosition),
        },
    }

    if FFlagSignalsNavP3Dispatch then
        NavigationCommands.down(NavigationCommands.fromLegacyPage(v3))
        return
    end

    a3.dependencies.dispatch(NavigateDown(v3))
end