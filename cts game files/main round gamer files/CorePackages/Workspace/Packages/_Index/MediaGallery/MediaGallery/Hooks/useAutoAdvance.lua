-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.Hooks.useAutoAdvance
-- Decompile time: 2.52 ms

local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local React = require(Parent.React)
local MediaGalleryConstants = require(MediaGallery.MediaGalleryConstants)
local useGuiObjectVisibility = require(MediaGallery.Hooks.useGuiObjectVisibility)

return function(a1)
    -- Line: 39
    -- upvalues: MediaGalleryConstants (val), React (val), useGuiObjectVisibility (val)
    -- types: a1: table
    local intervalSeconds = a1.intervalSeconds

    if not intervalSeconds then
        intervalSeconds = MediaGalleryConstants.AUTO_ADVANCE_DURATION_SECONDS
    end

    local u7, u8 = React.useBinding(0)
    local v1, u13 = React.useBinding(0)
    local v2 = React.useCallback(
        function() -- Line: 45; upvalues: u8 (val), u13 (val)
            u8(0)
            u13(0)
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.enabled, a1.scrollRight}
    local v4 = useCallback_2(
        function() -- Line: 50; upvalues: a1 (val)
            if not a1.enabled then
                return
            end

            a1.scrollRight()
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v5 = {u7, a1.scrollRight, intervalSeconds}
    local v6 = useCallback_3(
        function(a1_2)
            -- Line: 57
            -- upvalues: u7 (val), intervalSeconds (val), u8 (val), u13 (val), a1 (val)
            -- types: a1_2: number
            local v1 = u7:getValue() + a1_2

            if not (intervalSeconds <= v1) then
                u8(v1)
                u13(v1 / intervalSeconds)

                return
            end

            u8(0)
            u13(0)
            a1.scrollRight()
        end,
        v5
    )

    useGuiObjectVisibility(a1.galleryRef, a1.enabled and not a1.isMediaGalleryOccluded and not a1.isAutoAdvanceTimerSuspended, v6, v2)

    return {
        elapsedTimeBinding = u7,
        progressBinding = v1,
        resetProgress = v2,
        onVideoEnded = v4,
        onVideoProgressChanged = u13,
    }
end