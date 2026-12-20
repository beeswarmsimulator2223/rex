-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiModal
-- Decompile time: 1.22 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local ServerDrivenUi = require(Parent.ServerDrivenUi)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local React = require(Parent.React)
local reportModalImpression = require(ServerTriggeredModals.reportModalImpression)
local sendModalImpressionEvent = require(Parent.ServerTriggeredModalImpressions).sendModalImpressionEvent
local RoactServiceTags = require(Parent.RoactServiceTags)
local useRoactService = (require(Parent.RobloxAppHooks)).useRoactService
local AppPage = RobloxAppEnums.AppPage
local useSduiContext = ServerDrivenUi.useSduiContext
local SduiComponent = ServerDrivenUi.SduiComponent

return React.memo(function(a1)
    -- Line: 22
    -- upvalues: useRoactService (val), RoactServiceTags (val), useSduiContext (val), AppPage (val), React (val)
    -- upvalues: reportModalImpression (val), sendModalImpressionEvent (val), SduiComponent (val)
    -- types: a1: table
    local u4 = useRoactService(RoactServiceTags.RoactNetworking)
    local v1 = useSduiContext({appPage = AppPage.Home, dataUpdatedTimestamp = os.time()})
    local modalId = a1.modalId
    local modalType = a1.modalType

    React.useEffect(
        function()
            -- Line: 31
            -- upvalues: reportModalImpression (upval), u4 (val), modalId (val), modalType (val)
            -- upvalues: sendModalImpressionEvent (upval)
            reportModalImpression(u4, modalId, modalType)
            sendModalImpressionEvent(modalId, modalType)
        end,
        {}
    )

    return React.createElement(
        SduiComponent,
        {debugName = "SduiModal", componentConfig = a1.sduiComponentConfig, sduiContext = v1}
    )
end)