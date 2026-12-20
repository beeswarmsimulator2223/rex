-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.VideoCaptureCTA
-- Decompile time: 5.23 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local CoreGui = game:GetService("CoreGui")
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useLocalization = Localization.Hooks.useLocalization
local useStyle = UIBlox.Core.Style.useStyle
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local EventNames = require(Parent_2.Analytics.EventNames)

return function(a1)
    -- Line: 31
    -- upvalues: useAnalytics (val), useStyle (val), useLocalization (val), React (val), EventNames (val), CoreGui (val)
    -- upvalues: normalizeFontFace (val), Button (val), ButtonType (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local v1 = useStyle()
    local v2 = useLocalization({
        videoCTATitle = "Feature.Captures.Title.VideoCTA",
        videoEducationalText = "Feature.Captures.Label.VideoEducationalText",
        startRecording = "Feature.Captures.Control.StartRecordingVideo",
        stopRecording = "Feature.Captures.Control.StopRecordingVideo",
    })
    local u11, u12 = React.useState(false)
    local useEffect = React.useEffect
    local v3 = {u2.fireEvent}

    useEffect(
        function() -- Line: 44; upvalues: u12 (val)
            local u12_2 = nil
            local v1 = settings():FindFirstChild("Game Options")

            if v1 then
                u12_2 = v1.VideoRecordingChangeRequest:connect(function(a1) -- Line: 48; upvalues: u12 (upval)
                    u12(a1)
                end)
            end

            return function() -- Line: 54; upvalues: u12_2 (ref)
                if u12_2 then
                    u12_2:disconnect()
                end
            end
        end,
        v3
    )

    local useCallback = React.useCallback
    v3 = {u2.fireEvent, u11, a1.closeSettingsMenu}
    local v4 = useCallback(
        function() -- Line: 61; upvalues: u11 (val), a1 (val), u2 (val), EventNames (upval), CoreGui (upval)
            if u11 then
                u2.fireEvent(EventNames.CapturesMigratedLegacyVideoRecordDeactivated)
            else
                a1.closeSettingsMenu()
                u2.fireEvent(EventNames.CapturesMigratedLegacyVideoRecordActivated)
            end

            CoreGui:ToggleRecording()
        end,
        v3
    )
    local Color = v1.Theme.BackgroundDefault.Color
    local Transparency = v1.Theme.BackgroundDefault.Transparency
    local Color_2 = v1.Theme.TextDefault.Color
    local v5 = v1.Font.BaseSize * v1.Font.CaptionBody.RelativeSize
    local Color_3 = v1.Theme.TextEmphasis.Color
    local v6 = v1.Font.BaseSize * v1.Font.Header2.RelativeSize
    local createElement = React.createElement
    local v7 = {
        BorderSizePixel = 0,
        LayoutOrder = 3,
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color,
        BackgroundTransparency = Transparency,
        Size = UDim2.fromScale(1, 0),
    }
    local v8 = {
        TextFrame = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.fromScale(0.7, 0),
            },
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                    }
                ),
                Title = React.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        FontFace = normalizeFontFace(v1.Tokens.Typography.TitleLarge.Font),
                        Size = UDim2.new(1, 0, 0, 30),
                        Text = v2.videoCTATitle,
                        TextColor3 = Color_3,
                        TextSize = v6,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                ),
                EducationalLabel = React.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        TextWrapped = true,
                        FontFace = normalizeFontFace(v1.Tokens.Typography.BodySmall.Font),
                        Size = UDim2.new(1, 0, 0, 40),
                        Text = v2.videoEducationalText,
                        TextColor3 = Color_2,
                        TextSize = v5,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v9 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Size = UDim2.fromOffset(224, 44),
    }
    local v10 = {}
    local createElement_7 = React.createElement
    local v11 = {
        buttonType = ButtonType.Secondary,
        onActivated = v4,
        size = UDim2.fromScale(1, 1),
    }
    local stopRecording = if not u11 then v2.startRecording else v2.stopRecording
    v11.text = stopRecording
    v10.RecordButton = createElement_7(Button, v11)
    v8.CapturesToggleFrame = createElement_6("Frame", v9, v10)

    return createElement("Frame", v7, v8)
end