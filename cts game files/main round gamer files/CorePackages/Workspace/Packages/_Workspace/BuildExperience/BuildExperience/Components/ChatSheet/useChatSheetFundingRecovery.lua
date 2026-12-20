-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.useChatSheetFundingRecovery
-- Decompile time: 4.58 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Chat.useChatSessionCore)
require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local useCreatorCreditChatUpsellViewModel = require(BuildExperience.Components.BuildChatPage.useCreatorCreditChatUpsellViewModel)
require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPageHost)

local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 16
    -- upvalues: React (val), FFlagBuildExperienceAdsAndRobuxTelemetry (val), useCreatorCreditChatUpsellViewModel (val)
    -- types: a3: number?, a4: number?, a5: string?, a6: boolean?
    local v1
    local v2, u10 = React.useState(false)
    local useCallback = React.useCallback
    local v3 = {a1.textBoxRef}
    local v4 = useCallback(
        function() -- Line: 25; upvalues: a1 (val), u10 (val)
            local current = a1.textBoxRef.current

            if current ~= nil then
                current.releaseFocus()
            end

            u10(true)
        end,
        v3
    )
    local v5 = React.useCallback(
        function() -- Line: 32; upvalues: u10 (val)
            u10(false)
        end,
        {}
    )
    local v6 = {a3, a5}

    React.useEffect(
        function() -- Line: 35; upvalues: u10 (val)
            u10(false)
        end,
        v6
    )

    local u30 = a1.currentSessionId or a5
    local u35 = if a1.answerForm == nil then
        if not v2 then a6 else if a3 == nil then a6 else false
    else
        false

    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        v6 = nil
    else
        local v7 = {a3, a4, u30, u35}
        v6 = React.useMemo(
            function() -- Line: 46; upvalues: a3 (val), a4 (val), u30 (val), u35 (val)
                return {
                    context = "chat_sheet_card",
                    granularity = {universeId = a3, placeId = a4, conversationId = u30},
                    isSurfaceVisible = u35,
                }
            end,
            v7
        )
    end

    local fundingFailure = a1.fundingFailure
    local v8 = {
        namedTier = if not a2 then
            "default"
        else
            if a2.selectedId ~= "advanced" then
                "default"
            else
                if not a2.internalTesting then
                    "advanced"
                else
                    if a2.internalTesting.isSelected then "default" else "advanced",
        isAssistantResponding = a1.isAssistantResponding,
    }
    v8.outOfCreditsPromptFailureCount = if not fundingFailure then nil else fundingFailure.count
    v8.outOfCreditsPromptFailureReason = if not fundingFailure then nil else fundingFailure.reason
    v8.onOpenCreatorCreditPage = if a3 == nil then nil else v4
    v8.telemetry = v6
    v8 = {card = useCreatorCreditChatUpsellViewModel(v8)}

    if not v2 or a3 == nil then
        v1 = nil
    else
        v1 = {
            activePage = {
                type = "creator-credit",
                entryContext = if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else "chat_sheet_card",
            },
        }
        v1.target = {isNewGameTarget = false, universeId = a3, placeId = a4, sessionId = a5}
        v1.onClose = v5
    end

    v8.page = v1

    return v8
end