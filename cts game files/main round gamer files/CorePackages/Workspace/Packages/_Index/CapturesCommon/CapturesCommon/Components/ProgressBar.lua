-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Components.ProgressBar
-- Decompile time: 4.20 ms

local Parent = script.Parent.Parent.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ButtonSize = Foundation.Enums.ButtonSize
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View

local function formatTime(a1) -- Line: 29; types: a1: number
    return string.format("%02d:%02d", math.floor(a1 / 60), (math.floor(a1 % 60)))
end

return function(a1)
    -- Line: 35
    -- upvalues: React (val), View (val), IconButton (val), ButtonSize (val), Text (val)
    -- types: a1: table
    local v1 = a1.timePosition / a1.timeLength
    local timePosition = a1.timePosition
    local v2 = string.format("%02d:%02d", math.floor(timePosition / 60), (math.floor(timePosition % 60)))
    local timeLength = a1.timeLength
    local v3 = string.format("%02d:%02d", math.floor(timeLength / 60), (math.floor(timeLength % 60)))
    local u33 = React.useRef(nil)
    local u37, u38 = React.useState(0)

    React.useEffect(
        function() -- Line: 42; upvalues: u33 (val), u38 (val)
            if u33 and u33.current then
                local u9 = u33.current.InputBegan:Connect(function(a1) -- Line: 49; upvalues: u38 (upval)
                    u38(a1.Position.X)
                end)
                return function() -- Line: 53; upvalues: u9 (val)
                    u9:Disconnect()
                end
            end
        end,
        {}
    )

    return React.createElement(
        View,
        {
            tag = {
                ["align-x-center align-y-center col size-full-1400"] = true,
                ["padding-medium"] = a1.isFullScreen,
                ["padding-x-medium"] = not a1.isFullScreen,
            },
        },
        {
            ProgressBarContainer = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "radius-small bg-over-media-0 size-full-200",
                    onActivated = React.useCallback(
                        function() -- Line: 58; upvalues: u33 (val), a1 (val), u37 (val)
                            if u33 and u33.current then
                                local X = u33.current.AbsolutePosition.X
                                local X_2 = u33.current.AbsoluteSize.X

                                a1.onProgressBarActivated((u37 - X) / X_2)
                            end
                        end,
                        {u37, a1.onProgressBarActivated}
                    ),
                    ref = u33,
                },
                {
                    Progress = React.createElement(
                        View,
                        {
                            tag = "radius-small bg-system-neutral",
                            Size = UDim2.fromScale(v1, 1),
                        }
                    ),
                }
            ),
            CTAContainer = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    isDisabled = true,
                    tag = "row flex-between align-x-center align-y-center size-full-1000",
                },
                {
                    PlayButton = React.createElement(
                        IconButton,
                        {
                            isDisabled = false,
                            LayoutOrder = 1,
                            icon = if not a1.isPlaying then
                                "icons/controls/media-play-medium"
                            else
                                "icons/controls/media-pause-medium",
                            onActivated = a1.onPlayButtonActivated,
                            size = ButtonSize.Medium,
                        }
                    ),
                    TimeText = if not a1.isTimeHidden then
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "auto-xy text-body-large",
                                Text = string.format("%s / %s", v2, v3),
                            }
                        )
                    else
                        nil,
                    MuteButton = React.createElement(
                        IconButton,
                        {
                            isDisabled = false,
                            LayoutOrder = 3,
                            icon = if not a1.isMuted then "icons/controls/speaker" else "icons/controls/speakerMute",
                            onActivated = a1.onMuteButtonActivated,
                            size = ButtonSize.Medium,
                        }
                    ),
                }
            ),
        }
    )
end