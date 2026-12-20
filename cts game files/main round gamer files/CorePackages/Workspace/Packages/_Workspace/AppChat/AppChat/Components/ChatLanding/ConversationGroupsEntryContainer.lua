-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationGroupsEntryContainer
-- Decompile time: 3.83 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local LuaAppNavigationContext = require(AppChat.LuaAppNavigationContext)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatLanding = script:FindFirstAncestor("ChatLanding")
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryEvents = require(ChatLanding.ChatLandingTelemetryEvents)
local getAppChatCommunitiesVisualConfig = require(AppChat.Utils.getAppChatCommunitiesVisualConfig)
local Images = UIBlox.App.ImageSet.Images
local IconName = Foundation.Enums.IconName
local DomLocators = require(AppChat.Utils.DomLocators)
local CustomConversationListEntry = require(script.Parent.CustomConversationListEntry)
local CustomConversationListRow = require(script.Parent.CustomConversationListRow.CustomConversationListRow)
local FFlagAppChatUseFoundationCustomConversationListRow = require(AppChat.Flags.FFlagAppChatUseFoundationCustomConversationListRow)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)

function ConversationGroupsEntryContainer(a1)
    -- Line: 30
    -- upvalues: getAppChatCommunitiesVisualConfig (val), useLocalization (val), React (val)
    -- upvalues: LuaAppNavigationContext (val), useTelemetry (val), ChatLandingTelemetryLayer (val), Images (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), DomLocators (val), ChatLandingTelemetryEvents (val)
    -- upvalues: FFlagAppChatUseFoundationCustomConversationListRow (val), CustomConversationListRow (val)
    -- upvalues: IconName (val), CustomConversationListEntry (val)
    -- types: a1: table
    local v1 = getAppChatCommunitiesVisualConfig()
    local v2 = useLocalization({
        createAndExploreGroupsText = "Feature.SocialTab.Label.CreateAndExploreGroups",
        groupsText = v1.label,
    })
    local u10 = React.useContext(LuaAppNavigationContext)
    local u14 = useTelemetry(ChatLandingTelemetryLayer.Context)
    local v3 = Images[v1.icon]
    local communities = if not FFlagDebugAppChatEnableDomLocators then
        nil
    else
        DomLocators.chatLandingConversationListHeader("communities")
    local v4 = {u14, u10}
    local v5 = React.useCallback(
        function() -- Line: 43; upvalues: u14 (val), ChatLandingTelemetryEvents (upval), u10 (val)
            u14.emit(
                ChatLandingTelemetryEvents.ChatLandingGroupsBtnClicked,
                {}
            )

            u10.navigateToGroups()
        end,
        v4
    )

    if FFlagAppChatUseFoundationCustomConversationListRow then
        return React.createElement(
            CustomConversationListRow,
            {
                key = "ConversationGroupsEntry",
                entryHeight = a1.entryHeight,
                entryIcon = IconName.ThreePeople,
                onActivated = v5,
                subTitleText = v2.createAndExploreGroupsText,
                titleText = v2.groupsText,
                testId = communities,
            }
        )
    end

    return React.createElement(
        CustomConversationListEntry,
        {
            key = "ConversationGroupsEntry",
            entryHeight = a1.entryHeight,
            entryIcon = v3,
            onActivated = v5,
            subTitleText = v2.createAndExploreGroupsText,
            titleText = v2.groupsText,
            testId = communities,
        }
    )
end

return ConversationGroupsEntryContainer