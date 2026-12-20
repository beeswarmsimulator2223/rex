-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.chatScroll
-- Decompile time: 3.07 ms

local chatConstants = require(script.Parent.chatConstants)
local u10 = game:DefineFastInt("BuildHistoryLoadTriggerViewportHeightPercent", 100)

return {
    getBottomCanvasPosition = function(a1) -- Line: 6; types: a1: userdata
        return (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y))
    end,
    getDistanceFromBottom = function(a1) -- Line: 10; types: a1: userdata
        return (math.max(0, (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y)) - a1.CanvasPosition.Y))
    end,
    getOffsetInViewport = function(a1, a2) -- Line: 27; types: a1: userdata, a2: userdata
        return a2.AbsolutePosition.Y - a1.AbsolutePosition.Y
    end,
    isScrolledToBottom = function(a1) -- Line: 14; upvalues: chatConstants (val); types: a1: userdata
        return (math.max(0, (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y)) - a1.CanvasPosition.Y))
            <= chatConstants.BOTTOM_SCROLL_THRESHOLD
    end,
    isScrolledToTop = function(a1) -- Line: 18; types: a1: userdata
        return a1.CanvasPosition.Y <= 0
    end,
    isScrolledNearTop = function(a1) -- Line: 22; upvalues: u10 (val); types: a1: userdata
        return a1.CanvasPosition.Y / a1.AbsoluteWindowSize.Y <= u10 / 100
    end,
    scrollToBottom = function(a1) -- Line: 31; types: a1: userdata
        a1.CanvasPosition = Vector2.new(0, (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y)))
    end,
    syncScrollFromBottom = function(a1, a2) -- Line: 36; upvalues: chatConstants (val); types: a1: userdata, a2: number
        local v1 = math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y)

        if a2 <= chatConstants.BOTTOM_SCROLL_THRESHOLD then
            a1.CanvasPosition = Vector2.new(0, v1)
            return
        end

        a1.CanvasPosition = Vector2.new(0, (math.max(0, v1 - a2)))
    end,
}