-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.VideoSelectionPlaybackDetector
-- Decompile time: 2.71 ms

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local React = require(Parent.React)
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local VideoPlaybackCoordinator = require(VideoUtils.VideoPlaybackCoordinator)
local FFlagPromptsVideoSheetSupport = (require(Parent.SharedFlags)).FFlagPromptsVideoSheetSupport

return function(a1)
    -- Line: 17
    -- upvalues: React (val), FFlagPromptsVideoSheetSupport (val), VideoPlaybackCoordinator (val), VideoEndReason (val)
    -- types: a1: table
    local useEffect = React.useEffect
    local v1 = {a1.isSelected, a1.requestVideoPlayback, a1.cancelVideoPlayback}

    useEffect(
        function()
            -- Line: 19
            -- upvalues: a1 (val), FFlagPromptsVideoSheetSupport (upval), VideoPlaybackCoordinator (upval)
            -- upvalues: VideoEndReason (upval)
            if not a1.isSelected then
                a1.cancelVideoPlayback(VideoEndReason.Unselected)
                return
            end

            if FFlagPromptsVideoSheetSupport and VideoPlaybackCoordinator.isExclusiveHeld() then
                return
            end

            a1.requestVideoPlayback(false)
        end,
        v1
    )

    if FFlagPromptsVideoSheetSupport then
        local useEffect_2 = React.useEffect
        v1 = {a1.isSelected, a1.requestVideoPlayback}

        useEffect_2(
            function() -- Line: 36; upvalues: a1 (val), VideoPlaybackCoordinator (upval)
                if not a1.isSelected then
                    return nil
                end

                local u8 = VideoPlaybackCoordinator.exclusiveHoldChanged:connect(function(a1_2)
                    -- Line: 41
                    -- upvalues: a1 (upval)
                    -- types: a1_2: boolean
                    if not a1_2 then
                        a1.requestVideoPlayback(false)
                    end
                end)

                return function() -- Line: 47; upvalues: u8 (val)
                    u8:disconnect()
                end
            end,
            v1
        )
    end

    return nil
end