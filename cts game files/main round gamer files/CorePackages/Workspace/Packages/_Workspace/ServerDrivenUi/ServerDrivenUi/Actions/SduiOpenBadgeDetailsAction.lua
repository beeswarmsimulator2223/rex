-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenBadgeDetailsAction
-- Decompile time: 3.43 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local IXPService = game:GetService("IXPService")
local Parent = ServerDrivenUi.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local FFlagLuaAppBadgeDetailsEnabled = require(Parent.SharedFlags).FFlagLuaAppBadgeDetailsEnabled
local fetchBadgeDetailsPage = require(Parent.Badges).fetchBadgeDetailsPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiLoadTimer = (require(Parent.SduiSharedUtilities)).SduiLoadTimer
local FFlagLuaAppBadgeDetailsLogExposure = require(Parent.SharedFlags).FFlagLuaAppBadgeDetailsLogExposure
local FStringLuaAppBadgeDetailsIxpLayer = require(Parent.SharedFlags).FStringLuaAppBadgeDetailsIxpLayer
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local u64 = UrlBuilder.fromString("www:badges")()

return function(a1, a2, a3, a4)
    -- Line: 32
    -- upvalues: SduiErrorType (val), SduiActionType (val), FFlagLuaAppBadgeDetailsLogExposure (val), IXPService (val)
    -- upvalues: FStringLuaAppBadgeDetailsIxpLayer (val), FFlagLuaAppBadgeDetailsEnabled (val), SduiLoadTimer (val)
    -- upvalues: fetchBadgeDetailsPage (val), AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), u64 (val)
    -- types: a4: userdata?
    local v1
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenBadgeDetails},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    if actionParams.badgeId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParam: badgeId", name = SduiActionType.OpenBadgeDetails},
            a3.appPage
        )
        return
    end

    if FFlagLuaAppBadgeDetailsLogExposure then
        IXPService:LogFlagLinkedUserLayerExposure(FStringLuaAppBadgeDetailsIxpLayer)
    end

    if not FFlagLuaAppBadgeDetailsEnabled then
        v1 = {
            name = AppPage.GenericWebPage,
            detail = ("%*/%*"):format(u64, actionParams.badgeId),
            extraProps = {transitionAnimation = "SlideInFromRight", title = actionParams.titleText},
        }

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a3.dependencies.dispatch(NavigateDown(v1))

        return
    end

    local BadgeDetails = SduiLoadTimer.createLoadTimer("BadgeDetails")
    BadgeDetails.start("navigate")
    fetchBadgeDetailsPage(actionParams.badgeId, BadgeDetails)

    v1 = {
        name = AppPage.BadgeDetails,
        extraProps = {badgeId = actionParams.badgeId, pageTimer = BadgeDetails},
    }

    if FFlagSignalsNavP3Dispatch then
        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
        return
    end

    a3.dependencies.dispatch(NavigateDown(v1))
end