-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.useTagAsViewportAutoplayCandidate
-- Decompile time: 15.04 ms

local CollectionService = game:GetService("CollectionService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local React = require(Parent.React)

require(script.Parent.FeedVideoPlaybackContext)

local ViewportAutoplayVideoKeyAttribute = require(script.Parent.ViewportAutoplayVideoKeyAttribute)
local UserIntentModeAutoplayCandidateTag = require(script.Parent.UserIntentModeAutoplayCandidateTag)
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local ViewportAutoplayCandidateTag = require(script.Parent.ViewportAutoplayCandidateTag)
local ViewportAutoplayRowSpanAttribute = require(script.Parent.ViewportAutoplayRowSpanAttribute)
local ViewportAutoplayCellVerticalPaddingAttribute = require(script.Parent.ViewportAutoplayCellVerticalPaddingAttribute)
local ViewportAutoplayAlignmentTypeAttribute = require(script.Parent.ViewportAutoplayAlignmentTypeAttribute)
local AlignmentType = require(Parent.DiscoveryTypes).GameCollectionItemTypes.AlignmentType
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppTileVideoCandidateOnly = require(Parent.SharedFlags).FFlagLuaAppTileVideoCandidateOnly
local FFlagLuaAppFixHiddenTileVideoCleanup = require(Parent.SharedFlags).FFlagLuaAppFixHiddenTileVideoCleanup
local FFlagLuaAppVideoAutoplayFeedElection = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayFeedElection
local FFlagLuaAppVideoAutoplayElectOnNewCandidate = require(script.Parent.FFlagLuaAppVideoAutoplayElectOnNewCandidate)

local function isVideoAutoplayCandidate(a1)
    -- Line: 31
    -- upvalues: FFlagLuaAppTileVideoCandidateOnly (val)
    -- types: a1: boolean?
    return not FFlagLuaAppTileVideoCandidateOnly or a1 == true
end

local function shouldTagUserIntentModeCandidate(a1, a2, a3)
    -- Line: 35
    -- upvalues: FFlagLuaAppFixHiddenTileVideoCleanup (val), FFlagLuaAppTileVideoCandidateOnly (val)
    -- types: a1: boolean?, a2: boolean?, a3: boolean
    return not (FFlagLuaAppFixHiddenTileVideoCleanup and a2)
        and (not FFlagLuaAppTileVideoCandidateOnly or a1 == true or a3)
end

local function shouldNotifyUserIntentModeCandidateRegistered(a1, a2)
    -- Line: 44
    -- upvalues: FFlagLuaAppVideoAutoplayFeedElection (val), FFlagLuaAppVideoAutoplayElectOnNewCandidate (val)
    -- types: a1: boolean, a2: boolean
    return a1
        or FFlagLuaAppVideoAutoplayFeedElection and (a2 or FFlagLuaAppVideoAutoplayElectOnNewCandidate)
end

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 55
    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (val), React (val), FFlagLuaAppFixHiddenTileVideoCleanup (val)
    -- upvalues: FFlagLuaAppTileVideoCandidateOnly (val), AlignmentType (val), ViewportAutoplayVideoKeyAttribute (val)
    -- upvalues: ViewportAutoplayRowSpanAttribute (val), ViewportAutoplayCellVerticalPaddingAttribute (val)
    -- upvalues: ViewportAutoplayAlignmentTypeAttribute (val), CollectionService (val)
    -- upvalues: ViewportAutoplayCandidateTag (val), UserIntentModeAutoplayCandidateTag (val)
    -- upvalues: FFlagLuaAppVideoAutoplayFeedElection (val), FFlagLuaAppVideoAutoplayElectOnNewCandidate (val)
    -- upvalues: VideoEndReason (val)
    -- types: a1: table, a3: boolean?, a4: boolean?, a5: number?, a6: number?, a7: string?, a8: table?
    local viewportVideoAutoplayController = if not a2 then nil else a2.viewportVideoAutoplayController
    local videoKey = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
        nil
    else
        if not a8 then nil else a8.videoKey
    local isUserIntentModeAutoplayCandidate = FFlagLuaAppOneByTwoHoverIdleAutoplay

    if isUserIntentModeAutoplayCandidate then
        isUserIntentModeAutoplayCandidate = false

        if a8 ~= nil then
            isUserIntentModeAutoplayCandidate = a8.isUserIntentModeAutoplayCandidate
        end
    end

    local u22 = FFlagLuaAppOneByTwoHoverIdleAutoplay

    if u22 then
        u22 = a8 ~= nil
    end

    local v1 = {
        viewportVideoAutoplayController,
        a1,
        if not FFlagLuaAppTileVideoCandidateOnly then nil else a3,
        if not FFlagLuaAppFixHiddenTileVideoCleanup then nil else a4,
        a5,
        a6,
        a7,
        if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else videoKey,
        if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else isUserIntentModeAutoplayCandidate,
        if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else u22,
    }
    React.useEffect(
        function()
            -- Line: 77
            -- upvalues: viewportVideoAutoplayController (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (upval), a3 (val)
            -- upvalues: a4 (val), isUserIntentModeAutoplayCandidate (val), FFlagLuaAppFixHiddenTileVideoCleanup (upval)
            -- upvalues: FFlagLuaAppTileVideoCandidateOnly (upval), a1 (val), a5 (val), a7 (val), AlignmentType (upval)
            -- upvalues: videoKey (val), ViewportAutoplayVideoKeyAttribute (upval)
            -- upvalues: ViewportAutoplayRowSpanAttribute (upval), ViewportAutoplayCellVerticalPaddingAttribute (upval)
            -- upvalues: a6 (val), ViewportAutoplayAlignmentTypeAttribute (upval), CollectionService (upval)
            -- upvalues: ViewportAutoplayCandidateTag (upval), UserIntentModeAutoplayCandidateTag (upval), u22 (val)
            -- upvalues: FFlagLuaAppVideoAutoplayFeedElection (upval)
            -- upvalues: FFlagLuaAppVideoAutoplayElectOnNewCandidate (upval), VideoEndReason (upval)
            local current, electOnNewCandidate, v1

            if not viewportVideoAutoplayController then
                return
            end

            if FFlagLuaAppOneByTwoHoverIdleAutoplay then
                if not (not (FFlagLuaAppFixHiddenTileVideoCleanup and a4)
                    and (not FFlagLuaAppTileVideoCandidateOnly or a3 == true
                        or isUserIntentModeAutoplayCandidate)) then
                    return
                end

                current = a1.current

                if not current then
                    return
                end

                if a5 == 2 and a7 ~= AlignmentType.LeftPin and a7 ~= AlignmentType.RightPin then
                    return
                end

                if FFlagLuaAppOneByTwoHoverIdleAutoplay and videoKey then
                    current:SetAttribute(ViewportAutoplayVideoKeyAttribute, videoKey)
                end

                if a5 ~= nil then
                    current:SetAttribute(ViewportAutoplayRowSpanAttribute, a5)
                    current:SetAttribute(ViewportAutoplayCellVerticalPaddingAttribute, a6)
                    current:SetAttribute(ViewportAutoplayAlignmentTypeAttribute, a7)
                end

                if not FFlagLuaAppOneByTwoHoverIdleAutoplay
                    or not FFlagLuaAppTileVideoCandidateOnly
                    or a3 == true then
                    CollectionService:AddTag(current, ViewportAutoplayCandidateTag)
                end

                if FFlagLuaAppOneByTwoHoverIdleAutoplay and isUserIntentModeAutoplayCandidate then
                    CollectionService:AddTag(current, UserIntentModeAutoplayCandidateTag)
                end

                if FFlagLuaAppOneByTwoHoverIdleAutoplay then
                    v1 = u22 and viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay()
                    electOnNewCandidate = viewportVideoAutoplayController.electOnNewCandidate

                    if v1
                        or FFlagLuaAppVideoAutoplayFeedElection
                            and (electOnNewCandidate or FFlagLuaAppVideoAutoplayElectOnNewCandidate) then
                        viewportVideoAutoplayController:onCandidateRegistered(current)
                    end
                elseif FFlagLuaAppVideoAutoplayFeedElection then
                    if viewportVideoAutoplayController.electOnNewCandidate
                        or FFlagLuaAppVideoAutoplayElectOnNewCandidate then
                        viewportVideoAutoplayController:onCandidateRegistered(current)
                    end
                end

                return function()
                    -- Line: 148
                    -- upvalues: CollectionService (upval), current (val), ViewportAutoplayCandidateTag (upval)
                    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (upval)
                    -- upvalues: UserIntentModeAutoplayCandidateTag (upval), a5 (upval)
                    -- upvalues: ViewportAutoplayRowSpanAttribute (upval)
                    -- upvalues: ViewportAutoplayCellVerticalPaddingAttribute (upval)
                    -- upvalues: ViewportAutoplayAlignmentTypeAttribute (upval)
                    -- upvalues: ViewportAutoplayVideoKeyAttribute (upval), viewportVideoAutoplayController (upval)
                    -- upvalues: VideoEndReason (upval)
                    CollectionService:RemoveTag(current, ViewportAutoplayCandidateTag)

                    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
                        CollectionService:RemoveTag(current, UserIntentModeAutoplayCandidateTag)
                    end

                    if a5 ~= nil then
                        current:SetAttribute(ViewportAutoplayRowSpanAttribute, nil)
                        current:SetAttribute(ViewportAutoplayCellVerticalPaddingAttribute, nil)
                        current:SetAttribute(ViewportAutoplayAlignmentTypeAttribute, nil)
                    end

                    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
                        current:SetAttribute(ViewportAutoplayVideoKeyAttribute, nil)
                    end

                    viewportVideoAutoplayController:resetIfActiveInstance(current, VideoEndReason.Unmounted)
                end
            end

            if FFlagLuaAppTileVideoCandidateOnly and not a3 then
                return
            end

            if FFlagLuaAppFixHiddenTileVideoCleanup and a4 then
                return
            end

            current = a1.current

            if not current then
                return
            end

            if a5 == 2 and a7 ~= AlignmentType.LeftPin and a7 ~= AlignmentType.RightPin then
                return
            end

            if FFlagLuaAppOneByTwoHoverIdleAutoplay and videoKey then
                current:SetAttribute(ViewportAutoplayVideoKeyAttribute, videoKey)
            end

            if a5 ~= nil then
                current:SetAttribute(ViewportAutoplayRowSpanAttribute, a5)
                current:SetAttribute(ViewportAutoplayCellVerticalPaddingAttribute, a6)
                current:SetAttribute(ViewportAutoplayAlignmentTypeAttribute, a7)
            end

            if not FFlagLuaAppOneByTwoHoverIdleAutoplay
                or not FFlagLuaAppTileVideoCandidateOnly
                or a3 == true then
                CollectionService:AddTag(current, ViewportAutoplayCandidateTag)
            end

            if FFlagLuaAppOneByTwoHoverIdleAutoplay and isUserIntentModeAutoplayCandidate then
                CollectionService:AddTag(current, UserIntentModeAutoplayCandidateTag)
            end

            if FFlagLuaAppOneByTwoHoverIdleAutoplay then
                v1 = u22 and viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay()
                electOnNewCandidate = viewportVideoAutoplayController.electOnNewCandidate

                if v1
                    or FFlagLuaAppVideoAutoplayFeedElection
                        and (electOnNewCandidate or FFlagLuaAppVideoAutoplayElectOnNewCandidate) then
                    viewportVideoAutoplayController:onCandidateRegistered(current)
                end
            elseif FFlagLuaAppVideoAutoplayFeedElection then
                if viewportVideoAutoplayController.electOnNewCandidate
                    or FFlagLuaAppVideoAutoplayElectOnNewCandidate then
                    viewportVideoAutoplayController:onCandidateRegistered(current)
                end
            end

            return function()
                -- Line: 148
                -- upvalues: CollectionService (upval), current (val), ViewportAutoplayCandidateTag (upval)
                -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (upval), UserIntentModeAutoplayCandidateTag (upval)
                -- upvalues: a5 (upval), ViewportAutoplayRowSpanAttribute (upval)
                -- upvalues: ViewportAutoplayCellVerticalPaddingAttribute (upval)
                -- upvalues: ViewportAutoplayAlignmentTypeAttribute (upval), ViewportAutoplayVideoKeyAttribute (upval)
                -- upvalues: viewportVideoAutoplayController (upval), VideoEndReason (upval)
                CollectionService:RemoveTag(current, ViewportAutoplayCandidateTag)

                if FFlagLuaAppOneByTwoHoverIdleAutoplay then
                    CollectionService:RemoveTag(current, UserIntentModeAutoplayCandidateTag)
                end

                if a5 ~= nil then
                    current:SetAttribute(ViewportAutoplayRowSpanAttribute, nil)
                    current:SetAttribute(ViewportAutoplayCellVerticalPaddingAttribute, nil)
                    current:SetAttribute(ViewportAutoplayAlignmentTypeAttribute, nil)
                end

                if FFlagLuaAppOneByTwoHoverIdleAutoplay then
                    current:SetAttribute(ViewportAutoplayVideoKeyAttribute, nil)
                end

                viewportVideoAutoplayController:resetIfActiveInstance(current, VideoEndReason.Unmounted)
            end
        end,
        v1
    )
end