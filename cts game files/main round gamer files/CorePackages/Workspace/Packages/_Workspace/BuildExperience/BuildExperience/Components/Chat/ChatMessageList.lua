-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatMessageList
-- Decompile time: 5.53 ms

local v1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local chatConstants = require(BuildExperience.Chat.chatConstants)

require(BuildExperience.Chat.chatTypes)

local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildChatCardCarousel = require(BuildExperience.Flags.FFlagBuildChatCardCarousel)
local FFlagBuildExperienceCompactEmptyState = require(BuildExperience.Flags.FFlagBuildExperienceCompactEmptyState)
local View = Foundation.View
local ChatHistoryLoadingState = require(script.Parent.ChatHistoryLoadingState)
local ChatMessageItem = require(script.Parent.ChatMessageItem)

return function(a1)
    -- Line: 39
    -- upvalues: React (val), ChatHistoryLoadingState (val), FFlagBuildChatCardCarousel (val)
    -- upvalues: FFlagBuildExperienceCompactEmptyState (val), View (val), ChatMessageItem (val), chatConstants (val)
    -- upvalues: FFlagBuildAgentAdCampaignCard (val)
    -- types: a1: table
    local v1
    local v2 = {}

    if #a1.messages ~= 0 then
        local id
        v1 = nil
        local v3 = nil

        for i, j in a1.messages, v1, v3 do
            id = j.id or ("Message%*"):format(i)
            v2[id] = (React.createElement(
                ChatMessageItem,
                {
                    message = j,
                    LayoutOrder = i * chatConstants.MESSAGE_LAYOUT_ORDER_STRIDE,
                    clockBinding = v4.clockBinding,
                    localToolActions = v4.localToolActions,
                    onPlaytest = v4.onPlaytest,
                    onPublish = v4.onPublish,
                    isPlaytestLoading = v4.isPlaytestLoading,
                    onAgentAdCampaignOfferSelected = if not FFlagBuildAgentAdCampaignCard then nil else v4.onAgentAdCampaignOfferSelected,
                    isPageVisible = v4.isPageVisible,
                    scrollingFrameRef = v4.scrollingFrameRef,
                    isAgentAdCampaignCreateDisabled = v4.isAgentAdCampaignCreateDisabled,
                    getAgentAdCampaignCardState = if not FFlagBuildAgentAdCampaignCard then nil else v4.getAgentAdCampaignCardState,
                    onAgentAdCampaignActive = if not FFlagBuildAgentAdCampaignCard then nil else v4.onAgentAdCampaignActive,
                }
            ))
        end

        return v2
    end

    local emptyState = a1.emptyState

    if a1.isHistoryLoading then
        emptyState = React.createElement(ChatHistoryLoadingState)
    end

    v1 = "col align-x-center align-y-center padding-large"

    if not FFlagBuildChatCardCarousel or not a1.isEmptyStateUnpadded then
        if FFlagBuildExperienceCompactEmptyState
            and a1.isEmptyStateBottomAligned
            and not a1.isHistoryLoading then
            v1 = "col align-x-center align-y-bottom padding-x-large padding-y-small"
        end
    elseif not a1.isHistoryLoading then
        v1 = "col align-x-center align-y-center"
    elseif FFlagBuildExperienceCompactEmptyState
        and a1.isEmptyStateBottomAligned
        and not a1.isHistoryLoading then
        v1 = "col align-x-center align-y-bottom padding-x-large padding-y-small"
    end

    if emptyState ~= nil then
        v2.EmptyState = React.createElement(
            View,
            {LayoutOrder = 0, Size = UDim2.fromScale(1, 1), tag = v1},
            emptyState
        )
    end

    return v2
end