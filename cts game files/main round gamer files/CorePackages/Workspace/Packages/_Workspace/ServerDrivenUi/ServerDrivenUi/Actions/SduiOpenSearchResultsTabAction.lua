-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenSearchResultsTabAction
-- Decompile time: 12.55 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local SearchTypes = (require(Parent.RobloxAppEnums)).SearchTypes
local SearchSourceEvent = (require(Parent.DiscoveryTypes)).SearchSourceEvent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SearchPageTabSwitchBridge = require(ServerDrivenUi.System.SearchPageTabSwitchBridge)

local function reportInvalidParam(a1, a2, a3)
    -- Line: 31
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.OpenSearchResultsTab, message = a2, propName = a3},
        a1.appPage
    )
end

return function(a1, a2, a3, a4)
    -- Line: 39
    -- upvalues: SduiErrorType (val), SduiActionType (val), SearchTypes (val), SearchSourceEvent (val)
    -- upvalues: SearchPageTabSwitchBridge (val)
    -- types: a4: userdata?
    local actionParams

    if (if not a1 then nil else a1.actionParams) == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenSearchResultsTab},
            a3.appPage
        )
        return
    end

    local searchType = actionParams.searchType

    if typeof(searchType) == "string" and searchType ~= "" then
        if SearchTypes[searchType] == nil then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    propName = "searchType",
                    name = SduiActionType.OpenSearchResultsTab,
                    message = ("Unknown searchType: %*"):format(searchType),
                },
                a3.appPage
            )
            return
        end

        local sourceEvent = actionParams.sourceEvent

        if sourceEvent == nil then
            SearchPageTabSwitchBridge.switchTab(searchType, SearchSourceEvent.SeeAll)
            return
        end

        if typeof(sourceEvent) == "string" and SearchSourceEvent[sourceEvent] ~= nil then
            SearchPageTabSwitchBridge.switchTab(searchType, SearchSourceEvent[sourceEvent])
            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "sourceEvent",
                name = SduiActionType.OpenSearchResultsTab,
                message = ("Unknown sourceEvent: %*"):format((tostring(sourceEvent))),
            },
            a3.appPage
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "searchType",
            name = SduiActionType.OpenSearchResultsTab,
            message = ("Invalid or missing searchType: %*"):format((tostring(searchType))),
        },
        a3.appPage
    )
end