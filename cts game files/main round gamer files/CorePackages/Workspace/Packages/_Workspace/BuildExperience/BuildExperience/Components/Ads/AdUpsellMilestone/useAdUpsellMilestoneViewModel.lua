-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.AdUpsellMilestone.useAdUpsellMilestoneViewModel
-- Decompile time: 4.19 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local adUpsellVisibilityUtils = require(script.Parent.adUpsellVisibilityUtils)

require(script.Parent.AdUpsellMilestoneView)

local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildAdUpsellPinned = require(BuildExperience.Flags.FFlagBuildAdUpsellPinned)

return function(a1)
    -- Line: 28
    -- upvalues: React (val), FFlagBuildAdUpsellPinned (val), adUpsellVisibilityUtils (val)
    -- upvalues: FFlagBuildAgentAdCampaignCard (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local useEffect = React.useEffect
    local v1 = {
        a1.anchorId,
        a1.isImpressed,
        a1.isPageVisible,
        a1.onImpression,
        a1.scrollingFrameRef,
    }

    useEffect(
        function()
            -- Line: 33
            -- upvalues: a1 (val), u8 (val), u4 (val), FFlagBuildAdUpsellPinned (upval), adUpsellVisibilityUtils (upval)
            if a1.isImpressed then
                u8.current = a1.anchorId
                return
            end

            if u8.current == a1.anchorId then
                return
            end

            local current = u4.current

            if FFlagBuildAdUpsellPinned then
                if current ~= nil and a1.isPageVisible then
                    u8.current = a1.anchorId
                    a1.onImpression(a1.anchorId)

                    return
                end

                return
            end

            local scrollingFrameRef = a1.scrollingFrameRef

            if scrollingFrameRef then
                scrollingFrameRef = a1.scrollingFrameRef.current
            end

            if scrollingFrameRef ~= nil and current ~= nil then
                local u29 = {}
                local u30 = false

                local function reportIfVisible()
                    -- Line: 67
                    -- upvalues: u8 (upval), a1 (upval), current (val), scrollingFrameRef (val)
                    -- upvalues: adUpsellVisibilityUtils (upval), u30 (ref), u29 (ref)
                    if u8.current ~= a1.anchorId
                        and a1.isPageVisible
                        and current:IsDescendantOf(scrollingFrameRef)
                        and adUpsellVisibilityUtils.isCardVisibleInScrollViewport(scrollingFrameRef, current) then
                        u8.current = a1.anchorId
                        a1.onImpression(a1.anchorId)

                        if u30 then
                            return
                        end

                        u30 = true

                        for i, j in u29 do
                            j:Disconnect()
                        end

                        table.clear(u29)
                    end
                end

                u29 = {
                    (scrollingFrameRef:GetPropertyChangedSignal("CanvasPosition")):Connect(reportIfVisible),
                    (scrollingFrameRef:GetPropertyChangedSignal("AbsolutePosition")):Connect(reportIfVisible),
                    (scrollingFrameRef:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(reportIfVisible),
                    (current:GetPropertyChangedSignal("AbsolutePosition")):Connect(reportIfVisible),
                    ((current:GetPropertyChangedSignal("AbsoluteSize")):Connect(reportIfVisible)),
                }

                reportIfVisible()

                return function() -- Line: 57; upvalues: u30 (ref), u29 (ref)
                    if u30 then
                        return
                    end

                    u30 = true

                    for i, j in u29 do
                        j:Disconnect()
                    end

                    table.clear(u29)
                end
            end
        end,
        v1
    )

    return {
        order = a1.order,
        congratsText = a1.congratsText,
        freePromotionsRemaining = if not FFlagBuildAgentAdCampaignCard then nil else a1.freePromotionsRemaining,
        cardRef = u4,
        isCreatePending = a1.isCreatePending,
        isCreateDisabled = a1.isCreateDisabled,
        onCreate = a1.onCreate,
        onDismiss = a1.onDismiss,
    }
end