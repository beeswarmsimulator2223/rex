-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Engagement.GetNextToastCoordinator
-- Decompile time: 4.12 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Signals = require(Parent.Signals)
local MomentsPostNextToast = require(Parent.DataHydration.MomentsPostNextToast)
local GetToastStore = require(Moments.Stores.GetToastStore)
local GetUploadStore = require(Moments.Stores.GetUploadStore)
local getCommentsSheetStore = require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local getExperienceDetailsSheetStore = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local createNextToastCoordinator = require(script.createNextToastCoordinator)
local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local FFlagMomentsLinkCopiedOnce = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)
local GetPostStatusCardStore = if not require(Parent.SharedFlags).FFlagMomentsPostFeedbackResultCards then
    nil
else
    require(Moments.Stores.GetPostStatusCardStore)
local getPostInsightsPageStore = if not FFlagMomentsCreatorAnalytics then
    nil
else
    require(Moments.Components.PostInsights.getPostInsightsPageStore)

local function createSessionCoordinator()
    -- Line: 26
    -- upvalues: GetToastStore (val), GetUploadStore (val), getCommentsSheetStore (val)
    -- upvalues: getExperienceDetailsSheetStore (val), getPostInsightsPageStore (val), GetPostStatusCardStore (val)
    -- upvalues: createNextToastCoordinator (val), MomentsPostNextToast (val), FFlagMomentsLinkCopiedOnce (val)
    local u2 = GetToastStore(false)
    local u5 = GetUploadStore(false)
    local u8 = getCommentsSheetStore(false)
    local u11 = getExperienceDetailsSheetStore(false)
    local u16 = if getPostInsightsPageStore == nil then nil else getPostInsightsPageStore(false)
    local u21 = if GetPostStatusCardStore == nil then nil else GetPostStatusCardStore(false)
    local success, err = pcall(function() -- Line: 33
        return game:GetService("AppLifecycleObserverService")
    end)

    return createNextToastCoordinator({
        postNextToast = MomentsPostNextToast,
        getHasOtherToast = function(a1) -- Line: 39; upvalues: u2 (val), FFlagMomentsLinkCopiedOnce (upval), u21 (val)
            local v1 = #u2.getToasts(a1) > 0
            local v2 = FFlagMomentsLinkCopiedOnce and u2.getHasPendingReplacement(a1)
            local v3 = false

            if u21 ~= nil then
                v3 = #u21.getCards(a1) > 0
            end

            return v1 or v2 or v3
        end,
        getIsUploading = function(a1) -- Line: 46; upvalues: u5 (val)
            return u5.getState(a1) == "Uploading"
        end,
        getIsCoveringSheetOpen = function(a1) -- Line: 50; upvalues: u8 (val), u11 (val), u16 (val)
            local v1 = u8.getIsOpen(a1)
            local v2 = u11.getIsOpen(a1)
            local v3 = false

            if u16 ~= nil then
                v3 = u16.getIsOpen(a1)
            end

            return v1 or v2 or v3
        end,
        onAppHidden = if not success then nil else err.OnHide,
        onAppShown = if not success then nil else err.OnUnhide,
    })
end

return Signals.createComputed(function(a1) -- Line: 61; upvalues: createSessionCoordinator (val)
    return createSessionCoordinator()
end)