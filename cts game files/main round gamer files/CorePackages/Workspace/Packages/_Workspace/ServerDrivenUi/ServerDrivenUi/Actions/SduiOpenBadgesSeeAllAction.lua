-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenBadgesSeeAllAction
-- Decompile time: 2.12 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local IXPService = game:GetService("IXPService")
local Parent = ServerDrivenUi.Parent
local navigateToBadgesSeeAll = require(Parent.Badges).navigateToBadgesSeeAll
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local FFlagLuaAppBadgesSeeAllLogExposure = require(Parent.SharedFlags).FFlagLuaAppBadgesSeeAllLogExposure
local FStringLuaAppBadgesSeeAllIxpLayer = (require(Parent.SharedFlags)).FStringLuaAppBadgesSeeAllIxpLayer

return function(a1, a2, a3, a4)
    -- Line: 18
    -- upvalues: SduiErrorType (val), SduiActionType (val), FFlagLuaAppBadgesSeeAllLogExposure (val), IXPService (val)
    -- upvalues: FStringLuaAppBadgesSeeAllIxpLayer (val), navigateToBadgesSeeAll (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenBadgesSeeAll},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if typeof(universeId) == "string" and universeId ~= "" then
        if FFlagLuaAppBadgesSeeAllLogExposure then
            IXPService:LogFlagLinkedUserLayerExposure(FStringLuaAppBadgesSeeAllIxpLayer)
        end

        navigateToBadgesSeeAll(a3.dependencies.getNavigation(), universeId)

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "universeId",
            name = SduiActionType.OpenBadgesSeeAll,
            message = ("Invalid or missing universeId: %*"):format((tostring(universeId))),
        },
        a3.appPage
    )
end