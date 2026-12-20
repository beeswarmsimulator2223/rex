-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Share.shareMoment
-- Decompile time: 7.36 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local makeFeedActionFields = require(Moments.Analytics.makeFeedActionFields)
local fetchShareLink = require(script.Parent.fetchShareLink)
local GetShareCountsStore = require(Moments.Stores.GetShareCountsStore)
local GetToastStore = require(Moments.Stores.GetToastStore)
local readAppPolicy = require(script.Parent.readAppPolicy)
local FFlagMomentsLinkCopiedOnce = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)
local FFlagMomentsLinkCopiedOnlyWhenCopied = require(Moments.Flags.FFlagMomentsLinkCopiedOnlyWhenCopied)

return function(a1)
    -- Line: 41
    -- upvalues: GetToastStore (val), fetchShareLink (val), FFlagMomentsLinkCopiedOnlyWhenCopied (val)
    -- upvalues: readAppPolicy (val), default (val), GetShareCountsStore (val), makeFeedActionFields (val)
    -- upvalues: Analytics (val), EventNames (val), FFlagMomentsLinkCopiedOnce (val)
    -- types: a1: table
    local momentId = a1.momentId
    local strings = a1.strings

    task.spawn(function()
        -- Line: 45
        -- upvalues: GetToastStore (upval), strings (val), a1 (val), fetchShareLink (upval), momentId (val)
        -- upvalues: FFlagMomentsLinkCopiedOnlyWhenCopied (upval), readAppPolicy (upval), default (upval)
        -- upvalues: GetShareCountsStore (upval), makeFeedActionFields (upval), Analytics (upval), EventNames (upval)
        -- upvalues: FFlagMomentsLinkCopiedOnce (upval)
        local function notifyFailure() -- Line: 46; upvalues: GetToastStore (upval), strings (upval)
            (GetToastStore(false)).triggerToast({text = "", title = strings.linkCopyFailed})
        end

        if a1.feedItemId ~= nil and a1.feedItemId ~= "" then
            local success, err = pcall(
                fetchShareLink,
                {
                    momentId = momentId,
                    feedItemId = a1.feedItemId,
                    description = a1.description,
                    title = strings.linkPreviewTitle,
                }
            )

            if success and err then
                local u19 = if not FFlagMomentsLinkCopiedOnlyWhenCopied then nil else false

                if not pcall(function()
                    -- Line: 67
                    -- upvalues: readAppPolicy (upval), default (upval), err (val)
                    -- upvalues: FFlagMomentsLinkCopiedOnlyWhenCopied (upval), u19 (ref)
                    local EligibleForCapturesFeature
                    local v1 = readAppPolicy()

                    if not v1 or not v1.EnableShareCaptureCTA then
                        EligibleForCapturesFeature = false
                    else
                        EligibleForCapturesFeature = v1.EligibleForCapturesFeature

                        if not EligibleForCapturesFeature then
                            EligibleForCapturesFeature = false
                        end
                    end

                    if EligibleForCapturesFeature then
                        default:shareUrl({context = "MomentsFeed", url = err})
                    else
                        default:setClipboardText({context = "MomentsFeed", text = err})

                        if FFlagMomentsLinkCopiedOnlyWhenCopied then
                            u19 = true
                        end
                    end
                end) then
                    (GetToastStore(false)).triggerToast({text = "", title = strings.linkCopyFailed})
                    return
                end

                GetShareCountsStore(false).markShared(momentId)

                if a1.logAction then
                    a1.logAction({})
                end

                local v1 = makeFeedActionFields(momentId, a1.feedItemId, a1.feedSessionId, "share")

                if v1 then
                    Analytics.fireAnalyticsEvent(EventNames.FeedShareButtonPressed, v1)
                end

                if not FFlagMomentsLinkCopiedOnlyWhenCopied or u19 then
                    GetToastStore(false).triggerToast({
                        text = "",
                        title = strings.linkCopied,
                        replaceKey = if not FFlagMomentsLinkCopiedOnce then nil else "MomentsLinkCopied",
                    })
                end

                return
            end

            ;(GetToastStore(false)).triggerToast({text = "", title = strings.linkCopyFailed})

            return
        end

        ;(GetToastStore(false)).triggerToast({text = "", title = strings.linkCopyFailed})
    end)
end