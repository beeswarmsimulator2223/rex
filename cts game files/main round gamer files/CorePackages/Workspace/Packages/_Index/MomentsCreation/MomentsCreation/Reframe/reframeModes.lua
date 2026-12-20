-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Reframe.reframeModes
-- Decompile time: 2.84 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local BuilderIcons = require(Parent.BuilderIcons)
local u9 = {CROPS = {"9:16", "4:5", "1:1", "16:9"}}
u9.MODES = {
    {id = "original", icon = BuilderIcons.Icon.VideoCamera},
    {id = "follow", icon = BuilderIcons.Icon.PersonWalking},
    {id = "front", icon = BuilderIcons.Icon.FrameFace},
    {id = "above", icon = BuilderIcons.Icon.ArrowDownToLine},
    {id = "orbit", icon = BuilderIcons.Icon.ArrowSpinClockwise},
    {id = "drone", icon = BuilderIcons.Icon.ArrowUpFromLine},
    {id = "action", icon = BuilderIcons.Icon.RectanglePlayStacked},
}
u9.DEFAULT_DISTANCE = 0.7
u9.DEFAULT_DRAFT = table.freeze({crop = "9:16", mode = "follow", reverse = false, distance = u9.DEFAULT_DISTANCE})
u9.ACTION_SHOT_MIN_SECONDS = 2

function u9.hasAdjustments(a1) -- Line: 57; types: a1: string
    local v1 = false

    if a1 ~= "original" then
        v1 = a1 ~= "action"
    end

    return v1
end

function u9.isReversible(a1) -- Line: 61; types: a1: string
    local v1 = true

    if a1 ~= "orbit" then
        v1 = a1 == "drone"
    end

    return v1
end

function u9.isModeEnabled(a1, a2) -- Line: 66; upvalues: u9 (val); types: a1: string, a2: number?
    if a1 == "action" and a2 ~= nil then
        return u9.ACTION_SHOT_MIN_SECONDS <= a2
    end

    return true
end

function u9.withMode(a1, a2) -- Line: 74; types: a1: table, a2: string
    return {reverse = false, crop = a1.crop, mode = a2, distance = a1.distance}
end

function u9.withReset(a1) -- Line: 84; upvalues: u9 (val); types: a1: table
    return {
        crop = a1.crop,
        mode = a1.mode,
        distance = u9.DEFAULT_DISTANCE,
        reverse = a1.reverse,
    }
end

function u9.isAdjusted(a1) -- Line: 93; upvalues: u9 (val); types: a1: table
    return a1.distance ~= u9.DEFAULT_DISTANCE
end

function u9.framesTheSame(a1, a2) -- Line: 99; upvalues: u9 (val); types: a1: table?, a2: table?
    local DEFAULT_DRAFT = a1 or u9.DEFAULT_DRAFT
    local DEFAULT_DRAFT_2 = a2 or u9.DEFAULT_DRAFT
    local v1 = false

    if DEFAULT_DRAFT.crop == DEFAULT_DRAFT_2.crop then
        v1 = false

        if DEFAULT_DRAFT.mode == DEFAULT_DRAFT_2.mode then
            v1 = false

            if DEFAULT_DRAFT.distance == DEFAULT_DRAFT_2.distance then
                v1 = DEFAULT_DRAFT.reverse == DEFAULT_DRAFT_2.reverse
            end
        end
    end

    return v1
end

return u9