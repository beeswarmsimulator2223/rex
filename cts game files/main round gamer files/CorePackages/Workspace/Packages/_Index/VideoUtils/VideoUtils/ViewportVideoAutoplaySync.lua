-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.ViewportVideoAutoplaySync
-- Decompile time: 4.10 ms

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local React = require(Parent.React)
local useViewportBounds = require(Parent.ViewportUtils).useViewportBounds

require(VideoUtils.ViewportVideoAutoplayController)

local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx = (require(Parent.SharedFlags)).FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx

return function(a1)
    -- Line: 22
    -- upvalues: useViewportBounds (val), React (val), FFlagLuaAppSduiSearchResultsVideoPreview (val)
    -- upvalues: FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- upvalues: VideoEndReason (val)
    -- types: a1: table
    local u3 = useViewportBounds(a1.scrollingFrameRef)
    local useEffect = React.useEffect
    local v1 = {a1.viewportAutoplayController, a1.scrollingFrameRef, u3}

    useEffect(
        function()
            -- Line: 27
            -- upvalues: a1 (val), FFlagLuaAppSduiSearchResultsVideoPreview (upval)
            -- upvalues: FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx (upval), u3 (val)
            local viewportAutoplayController = a1.viewportAutoplayController

            if not viewportAutoplayController then
                return
            end

            if not FFlagLuaAppSduiSearchResultsVideoPreview then
                viewportAutoplayController:setWinnerLineOffsetFromTopBarPx(FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx)
            end

            viewportAutoplayController:setFeedScopeRef(a1.scrollingFrameRef)
            viewportAutoplayController:setViewPortBounds(u3)
        end,
        v1
    )

    local useEffect_2 = React.useEffect
    v1 = {a1.viewportAutoplayController}

    useEffect_2(
        function()
            -- Line: 49
            -- upvalues: a1 (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (upval), VideoEndReason (upval)
            local viewportAutoplayController = a1.viewportAutoplayController

            if not viewportAutoplayController then
                return
            end

            return function()
                -- Line: 55
                -- upvalues: viewportAutoplayController (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (upval)
                -- upvalues: VideoEndReason (upval)
                viewportAutoplayController:setFeedScopeRef({})

                if FFlagLuaAppOneByTwoHoverIdleAutoplay then
                    viewportAutoplayController:clearUserIntentCandidate()
                end

                viewportAutoplayController:reset(VideoEndReason.Unmounted)
            end
        end,
        v1
    )

    return nil
end