-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat
-- Decompile time: 3.78 ms

local Parent = script.Parent
local ActionBindableEvent = (require(Parent.ExpChatShared)).ActionBindableEvent
local useExpChatMessagesReducerSlice = require(script.useExpChatMessagesReducerSlice)

return {
    Events = require(script.Events),
    mountClientApp = require(script.mountClientApp),
    listenToDispatch = require(script.listenToDispatch)(ActionBindableEvent),
    GlobalFlags = require(script.GlobalFlags),
    getExperienceChatVisualConfig = require(script.getExperienceChatVisualConfig),
    Stores = require(script.Stores),
    Hooks = {useExpChatMessagesReducerSlice = useExpChatMessagesReducerSlice},
    isUserChatEnabled = require(script.isUserChatEnabled),
    requestSelectTab = require(script.ExternalNavigation.requestSelectTab),
    requestSelectFriendsTab = require(script.ExternalNavigation.requestSelectFriendsTab),
    isHistoricalMessage = require(script.isHistoricalMessage),
    shouldSkipHistoricalMessage = require(script.shouldSkipHistoricalMessage),
    shouldSuppressUnreadForTabMetadata = require(script.shouldSuppressUnreadForTabMetadata),
    ExpChatPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.ExpChatPerfTracker,
    ["jest.config"] = script["jest.config"],
    ["jest.bench.config"] = script["jest.bench.config"],
    ["mockDataModel-jest.config"] = script["mockDataModel-jest.config"],
}