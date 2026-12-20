-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Analytics.getImpressionsTag
-- Decompile time: 1.82 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
require(Parent.UnifiedLogging)

local SduiErrors = require(Parent.SduiCoreSystem).SduiErrors

return function(a1, a2, a3, a4) -- Line: 13; upvalues: SduiErrors (val); types: a1: number, a4: string?
    local collectionId = nil
    local collectionComponentType = nil

    if not a2 then
        a3.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.GetImpressionsTagMissingCollectionData,
            {name = a4},
            a3.appPage
        )
    else
        collectionId = a2.collectionId
        collectionComponentType = a2.collectionComponentType

        if not collectionComponentType then
            a3.dependencies.logger.reportError(
                SduiErrors.SduiErrorType.GetImpressionsTagMissingCollectionComponentType,
                {name = a4},
                a3.appPage
            )
        end

        if not collectionId then
            a3.dependencies.logger.reportError(
                SduiErrors.SduiErrorType.GetImpressionsTagMissingCollectionId,
                {name = a4},
                a3.appPage
            )
        end
    end

    local routeName = a3.routeName or a3.appPage

    return (("%*_%*_%*_%*_%*"):format(a4, collectionComponentType, routeName, collectionId or -1, a1))
end