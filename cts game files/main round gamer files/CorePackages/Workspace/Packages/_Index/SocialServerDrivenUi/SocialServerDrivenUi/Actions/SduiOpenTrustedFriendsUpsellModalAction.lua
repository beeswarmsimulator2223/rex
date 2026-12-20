-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.SduiOpenTrustedFriendsUpsellModalAction
-- Decompile time: 4.21 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Sources = require(Parent.SocialLuaAnalytics).Analytics.Enums.Sources
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1, a2, a3)
    -- Line: 23
    -- upvalues: SduiErrorType (val), SduiActionType (val), Sources (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParams",
                name = SduiActionType.OpenTrustedFriendsUpsellModal,
            },
            a3.appPage
        )
        return
    end

    local targetUserId = actionParams.targetUserId

    if targetUserId ~= nil and targetUserId ~= "" then
        local source = actionParams.source
        local v1 = {
            name = AppPage.TrustedContactsModal,
            props = {
                userId = targetUserId,
                source = if typeof(source) ~= "string" then
                    Sources.PartyChatConversationUpsell
                else
                    if source == "" then Sources.PartyChatConversationUpsell else source,
            },
        }

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a3.dependencies.dispatch(NavigateDown(v1))

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing actionParam: targetUserId",
            propName = "targetUserId",
            name = SduiActionType.OpenTrustedFriendsUpsellModal,
        },
        a3.appPage
    )
end