-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatMessageItem
-- Decompile time: 8.86 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local chatTypes = require(BuildExperience.Chat.chatTypes)
local adCampaignEligibilityTool = require(BuildExperience.Chat.adCampaignEligibilityTool)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local ChatTurnBlock = require(script.Parent.ChatTurnBlock)
local ChatUserMessage = require(script.Parent.ChatUserMessage)

local function areUserImagesEqual(a1, a2) -- Line: 57; types: a1: table?, a2: table?
    local v1
    local v2 = a1 or {}
    local v3 = a2 or {}

    if #v2 ~= #v3 then
        return false
    end

    for i, j in v2 do
        v1 = v3[i]

        if v1 ~= nil and j.capture == v1.capture and j.uri == v1.uri then
            continue
        end

        return false
    end

    return true
end

local function areResourceAttachmentsEqual(a1, a2)
    -- Line: 72
    -- upvalues: chatTypes (val)
    -- types: a1: table?, a2: table?
    local v1
    local v2 = a1 or {}
    local v3 = a2 or {}

    if #v2 ~= #v3 then
        return false
    end

    for i, j in v2 do
        v1 = v3[i]

        if v1 ~= nil
            and j.type == v1.type
            and (chatTypes.getResourceAttachmentUri(j)) == chatTypes.getResourceAttachmentUri(v1) then
            if j.type == "resource_link"
                and v1.type == "resource_link"
                and j.name ~= v1.name then
                return false
            end

            continue
        end

        return false
    end

    return true
end

local function hasCampaignCard(a1) -- Line: 103; upvalues: adCampaignEligibilityTool (val)
    if a1.turnState ~= nil and a1.turnState.toolCalls ~= nil then
        for i, j in a1.turnState.toolCalls do
            if adCampaignEligibilityTool.isCompletedEligibilityToolCall(j) then
                return true
            end
        end
    end

    return false
end

return React.memo(
    function(a1)
        -- Line: 29
        -- upvalues: React (val), ChatUserMessage (val), ChatTurnBlock (val), FFlagBuildAgentAdCampaignCard (val)
        -- types: a1: table
        local message = a1.message

        if message.kind == "user_message" then
            return React.createElement(
                ChatUserMessage,
                {message = message, LayoutOrder = a1.LayoutOrder}
            )
        end

        return React.createElement(
            ChatTurnBlock,
            {
                turn = message,
                LayoutOrder = a1.LayoutOrder,
                clockBinding = a1.clockBinding,
                localToolActions = a1.localToolActions,
                onPlaytest = a1.onPlaytest,
                onPublish = a1.onPublish,
                isPlaytestLoading = a1.isPlaytestLoading,
                onAgentAdCampaignOfferSelected = if not FFlagBuildAgentAdCampaignCard then nil else a1.onAgentAdCampaignOfferSelected,
                isPageVisible = a1.isPageVisible,
                scrollingFrameRef = a1.scrollingFrameRef,
                isAgentAdCampaignCreateDisabled = a1.isAgentAdCampaignCreateDisabled,
                getAgentAdCampaignCardState = if not FFlagBuildAgentAdCampaignCard then nil else a1.getAgentAdCampaignCardState,
                onAgentAdCampaignActive = if not FFlagBuildAgentAdCampaignCard then nil else a1.onAgentAdCampaignActive,
            }
        )
    end,
    function(a1, a2)
        -- Line: 114
        -- upvalues: areUserImagesEqual (val), areResourceAttachmentsEqual (val), FFlagBuildAgentAdCampaignCard (val)
        -- upvalues: hasCampaignCard (val)
        -- types: a1: table, a2: table
        local message = a1.message
        local message_2 = a2.message

        if message.id ~= nil and message.id == message_2.id then
            local v1, v2

            if message.kind ~= message_2.kind or a1.LayoutOrder ~= a2.LayoutOrder then
                return false
            end

            if message_2.kind == "user_message" then
                v1 = false

                if message.text == message_2.text then
                    v1 = areUserImagesEqual(message.images, message_2.images)
                        and areResourceAttachmentsEqual(message.resourceAttachments, message_2.resourceAttachments)
                end

                return v1
            end

            if a1.isPlaytestLoading ~= a2.isPlaytestLoading then
                return false
            end

            if not FFlagBuildAgentAdCampaignCard then
                if message.isLatestPublishTurn ~= message_2.isLatestPublishTurn then
                    return false
                end

                v1 = message.isDone == true
                v2 = message_2.isDone == true

                return v1 and v2
            end

            if not hasCampaignCard(message) and not hasCampaignCard(message_2) then
                if message.isLatestPublishTurn ~= message_2.isLatestPublishTurn then
                    return false
                end

                v1 = message.isDone == true
                v2 = message_2.isDone == true

                return v1 and v2
            end

            if a1.onAgentAdCampaignOfferSelected == a2.onAgentAdCampaignOfferSelected
                and a1.getAgentAdCampaignCardState == a2.getAgentAdCampaignCardState
                and a1.onAgentAdCampaignActive == a2.onAgentAdCampaignActive
                and a1.isPageVisible == a2.isPageVisible
                and a1.scrollingFrameRef == a2.scrollingFrameRef
                and a1.isAgentAdCampaignCreateDisabled == a2.isAgentAdCampaignCreateDisabled then
                if message.isLatestPublishTurn ~= message_2.isLatestPublishTurn then
                    return false
                end

                v1 = message.isDone == true
                v2 = message_2.isDone == true

                return v1 and v2
            end

            return false
        end

        return false
    end
)