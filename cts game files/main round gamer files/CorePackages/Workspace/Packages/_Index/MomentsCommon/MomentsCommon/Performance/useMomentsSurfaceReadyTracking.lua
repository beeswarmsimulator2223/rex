-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Performance.useMomentsSurfaceReadyTracking
-- Decompile time: 2.55 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(MomentsCommon.Media.MediaTypes)

local useHasPresentedFrame = require(MomentsCommon.Media.useHasPresentedFrame)
local MomentsSurfaceLoadManager = require(script.Parent.MomentsSurfaceLoadManager)
local CaptureKind = require(MomentsCommon.Enums.CaptureKind)

return function(a1)
    -- Line: 22
    -- upvalues: React (val), useHasPresentedFrame (val), Signals (val), SignalsReact (val)
    -- upvalues: MomentsSurfaceLoadManager (val), CaptureKind (val)
    -- types: a1: table
    local controller = a1.controller
    local isVideo = a1.isVideo
    local enabled = a1.enabled
    local u7 = React.useRef(nil)
    local v1 = useHasPresentedFrame(controller, enabled and isVideo)
    local v2 = {controller}
    local v3 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 37; upvalues: Signals (upval), controller (val)
                return Signals.createComputed(function(a1) -- Line: 38; upvalues: controller (upval)
                    if controller == nil then
                        return nil
                    end

                    return controller.getState(a1).readiness
                end)
            end,
            v2
        ))
    )
    local u24 = if not isVideo then v3 == "Ready" else v1
    local v4 = {enabled, u24, isVideo, controller}

    React.useEffect(
        function()
            -- Line: 49
            -- upvalues: enabled (val), u24 (val), controller (val), u7 (val), MomentsSurfaceLoadManager (upval)
            -- upvalues: isVideo (val), CaptureKind (upval)
            if enabled and u24 and controller ~= nil and u7.current ~= controller then
                u7.current = controller
                MomentsSurfaceLoadManager.markSurfaceReady(if not isVideo then CaptureKind.Screenshot else CaptureKind.Video)
            end
        end,
        v4
    )
end