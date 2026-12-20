-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdPlayer.AdPlayer.components.AdPlayerComponent
-- Decompile time: 10.45 ms

local RunService = game:GetService("RunService")
local AdPlayer = script:FindFirstAncestor("AdPlayer")
local Parent = AdPlayer.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local ReportAdPopup = (require(Parent.AdGuiInteractivity)).ReportAdPopup
local components = AdPlayer.components
local VideoOverlayComponent = require(components.VideoOverlayComponent)
local ExitConfirmationModalComponent = require(components.ExitConfirmationModalComponent)
local u35 = table.freeze({Loading = 1, Paused = 2, Playing = 3})

return function(a1)
    -- Line: 33
    -- upvalues: useTokens (val), React (val), u35 (val), RunService (val), components (val), View (val)
    -- upvalues: StateLayerAffordance (val), ExitConfirmationModalComponent (val), ReportAdPopup (val)
    -- upvalues: VideoOverlayComponent (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, u7 = React.useState(0)
    local v3, u12 = React.useBinding(0)
    local v4, u17 = React.useState(false)
    local v5, u22 = React.useState(false)
    local u27, u28 = React.useState(u35.Loading)
    local u32 = React.useRef(nil)
    local u36 = React.useRef(nil)

    local function dismissModals() -- Line: 48; upvalues: u17 (val), u22 (val), u32 (val)
        u17(false)
        u22(false)

        local v1 = u32:getValue()

        if v1 then
            v1.dismissModals()
        end
    end

    React.useEffect(
        function()
            -- Line: 57
            -- upvalues: u36 (val), u28 (val), u35 (upval), u7 (val), a1 (val), RunService (upval), u12 (val)
            local u3 = u36:getValue()

            if not u3.IsLoaded then
                u3.Loaded:Wait()
            end

            u28(u35.Playing)
            u7(u3.TimeLength)
            u3.Ended:Connect(a1.onComplete)

            local u28_2 = RunService.RenderStepped:Connect(function() -- Line: 67; upvalues: u3 (val), u12 (upval)
                if 0 < u3.TimeLength then
                    u12(u3.TimePosition / u3.TimeLength)
                end
            end)
            a1.onVideoFrameLoaded(u3)

            return function() -- Line: 75; upvalues: u28_2 (val)
                u28_2:Disconnect()
            end
        end,
        {}
    )

    local v6 = v4 or v5
    local v7 = false

    if u27 == u35.Playing then
        v7 = not v6
    end

    local v8 = nil

    if RunService:IsStudio() then
        v8 = React.createElement(
            require(components.TestAdDisclaimerComponent),
            {isEligible = a1.isEligible}
        )
    end

    return React.createElement(
        View,
        {
            tag = "size-full",
            onActivated = function() -- Line: 92
            end,
            stateLayer = {affordance = StateLayerAffordance.None},
            backgroundStyle = v1.Color.Extended.Black.Black_100,
        },
        {
            videoFrame = React.createElement(
                "VideoFrame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Video = a1.creativeAssetUrl,
                    Playing = v7,
                    Transparency = if not v4 then 0 else 0.4,
                    ref = u36,
                },
                {
                    React.createElement(
                        "UIAspectRatioConstraint",
                        {
                            AspectRatio = 1.7777777777777777,
                            AspectType = Enum.AspectType.FitWithinMaxSize,
                        }
                    ),
                    testAdDisclaimer = v8,
                    confirmExitModal = React.createElement(
                        ExitConfirmationModalComponent,
                        {
                            Enabled = v4,
                            onCancel = function() -- Line: 116; upvalues: u17 (val)
                                u17(false)
                            end,
                            onConfirm = a1.onCancel,
                        }
                    ),
                    reportAdModal = React.createElement(
                        ReportAdPopup,
                        {
                            showReportAdPopup = v5,
                            onClose = function() -- Line: 123; upvalues: u22 (val)
                                u22(false)
                            end,
                            onOpen = function() -- Line: 126; upvalues: u22 (val)
                                u22(true)
                            end,
                            adInfo = a1.getReportAdInfo(),
                        }
                    ),
                    videoOverlay = React.createElement(
                        VideoOverlayComponent,
                        {
                            ref = u32,
                            alpha = v3,
                            totalDuration = v2,
                            parentModalOpen = v6,
                            dismissModals = function() -- Line: 43; upvalues: u17 (val), u22 (val)
                                u17(false)
                                u22(false)
                            end,
                            parentPaused = not v7,
                            showWhyThisAd = a1.showWhyThisAd,
                            setPaused = function(a1) -- Line: 139; upvalues: u27 (val), u35 (upval), u28 (val)
                                if u27 ~= u35.Loading then
                                    u28(if not a1 then u35.Playing else u35.Paused)
                                end
                            end,
                            showReportAdModal = function() -- Line: 144; upvalues: u22 (val)
                                u22(true)
                            end,
                            showExitConfirmationModal = function() -- Line: 147; upvalues: u17 (val), u22 (val), u32 (val)
                                u17(false)
                                u22(false)

                                local v1 = u32:getValue()

                                if v1 then
                                    v1.dismissModals()
                                end

                                u17(true)
                            end,
                        }
                    ),
                }
            ),
        }
    )
end