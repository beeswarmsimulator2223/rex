-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Actions.SduiOpenGameItemDetailsAction
-- Decompile time: 4.44 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local isGameItemType = require(ExperienceStoreServerDrivenUi.Utils.isGameItemType)
local navigateToGameItemDetails = require(ExperienceStoreServerDrivenUi.Navigation.navigateToGameItemDetails)
local navigateToLegacyGameItemPage = require(ExperienceStoreServerDrivenUi.Navigation.navigateToLegacyGameItemPage)
local FFlagEnableGameItemDetailsSdui = require(Parent.SharedFlags).FFlagEnableGameItemDetailsSdui
local FStringGameItemDetailsIxpLayer = require(ExperienceStoreServerDrivenUi.Flags.FStringGameItemDetailsIxpLayer)

local function reportInvalidParam(a1, a2, a3)
    -- Line: 19
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            name = SduiActionType.OpenGameItemDetails,
            message = ("Invalid or missing %*: %*"):format(a2, (tostring(a3))),
            propName = a2,
        },
        a1.appPage
    )
end

return function(a1, a2, a3)
    -- Line: 27
    -- upvalues: SduiErrorType (val), SduiActionType (val), isGameItemType (val), FStringGameItemDetailsIxpLayer (val)
    -- upvalues: Parent (val), FFlagEnableGameItemDetailsSdui (val), navigateToGameItemDetails (val)
    -- upvalues: navigateToLegacyGameItemPage (val)
    local actionParams = a1 and a1.actionParams

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenGameItemDetails},
            a3.appPage
        )
        return
    end

    local itemId = actionParams.itemId

    if typeof(itemId) == "string" and itemId ~= "" then
        local itemType = actionParams.itemType

        if not isGameItemType(itemType) then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    propName = "itemType",
                    name = SduiActionType.OpenGameItemDetails,
                    message = ("Invalid or missing itemType: %*"):format((tostring(itemType))),
                },
                a3.appPage
            )
            return
        end

        local universeId = actionParams.universeId

        if typeof(universeId) == "string" and universeId ~= "" then
            if FStringGameItemDetailsIxpLayer ~= "" then
                require(Parent.IxpServiceWrapper).IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringGameItemDetailsIxpLayer)
            end

            local v1 = {itemType = itemType, itemId = itemId, universeId = universeId}

            if FFlagEnableGameItemDetailsSdui then
                navigateToGameItemDetails(a3.dependencies.getNavigation(), v1)
                return
            end

            local v2 = navigateToLegacyGameItemPage(a3, a2, v1)

            if v2 ~= nil then
                a3.dependencies.logger.reportError(
                    SduiErrorType.FailedToExecuteAction,
                    {
                        name = SduiActionType.OpenGameItemDetails,
                        message = ("Couldn't open the legacy page for item %*: %*"):format(itemId, v2),
                    },
                    a3.appPage
                )
            end

            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "universeId",
                name = SduiActionType.OpenGameItemDetails,
                message = ("Invalid or missing universeId: %*"):format((tostring(universeId))),
            },
            a3.appPage
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "itemId",
            name = SduiActionType.OpenGameItemDetails,
            message = ("Invalid or missing itemId: %*"):format((tostring(itemId))),
        },
        a3.appPage
    )
end