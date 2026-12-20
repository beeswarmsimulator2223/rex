-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Hooks.useCaptureScreenshotV2
-- Decompile time: 3.30 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Constants = require(AbuseReportMenu.Components.Constants)

require(AbuseReportMenu.Components.Types)

local TnSIXPWrapper = require(AbuseReportMenu.IXP.TnSIXPWrapper)
local runScreenshotCaptureSequence = require(script.Parent.runScreenshotCaptureSequence)

local function emptySnapshot() -- Line: 29; upvalues: Constants (val)
    return {screenshotId = "", identificationResults = Constants.InitialIdentificationResults}
end

return function()
    -- Line: 54
    -- upvalues: React (val), Constants (val), TnSIXPWrapper (val), runScreenshotCaptureSequence (val)
    local u5 = React.useRef({screenshotId = "", identificationResults = Constants.InitialIdentificationResults})
    local v1, u10 = React.useState(false)
    local idle = React.useRef("idle")
    local v2 = TnSIXPWrapper.getReportAnythingAvatarEnabled()
        or TnSIXPWrapper.getReportAnythingExperienceEnabled()
    local u25 = React.useRef(v2)
    u25.current = v2
    local v3 = React.useCallback(
        function() -- Line: 71; upvalues: u5 (val), Constants (upval), idle (val), u10 (val)
            u5.current = {screenshotId = "", identificationResults = Constants.InitialIdentificationResults}
            idle.current = "idle"

            u10(false)
        end,
        {}
    )
    local v4 = React.useCallback(
        function() -- Line: 77; upvalues: idle (val)
            return idle.current == "capturing"
        end,
        {}
    )

    return {
        captureIfApplicable = React.useCallback(
            function(a1)
                -- Line: 81
                -- upvalues: u25 (val), idle (val), runScreenshotCaptureSequence (upval), u10 (val), u5 (val)
                -- types: a1: table
                if u25.current and idle.current == "idle" then
                    idle.current = "capturing"
                    runScreenshotCaptureSequence({
                        hide = a1.hide,
                        show = a1.show,
                        onScreenshotTaken = function() -- Line: 91; upvalues: u10 (upval)
                            u10(true)
                        end,
                        onScreenshotUploaded = function(a1) -- Line: 94; upvalues: u5 (upval); types: a1: string
                            u5.current = {
                                screenshotId = a1,
                                identificationResults = u5.current.identificationResults,
                            }
                        end,
                        onIdentificationCompleted = function(a1) -- Line: 100; upvalues: u5 (upval)
                            u5.current = {
                                screenshotId = u5.current.screenshotId,
                                identificationResults = a1,
                            }
                        end,
                        onCaptureEnd = function() -- Line: 106; upvalues: idle (upval)
                            idle.current = "done"
                        end,
                    })
                end
            end,
            {}
        ),
        reset = v3,
        getIsCapturing = v4,
        isCaptureApplicable = v2,
        isScreenshotTaken = v1,
        snapshotRef = u5,
    }
end