-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.AdsInteractivityControls
-- Decompile time: 41.43 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Roact = require(Parent.Roact)
local ColorMode = require(Parent.Foundation).Enums.ColorMode
local FadeController = require(Parent_2.FadeController)
local AdLabel = require(Parent_2.AdLabel)
local CircularButton = require(Parent_2.CircularButton)
local LivePreviewWatermark = require(Parent_2.LivePreviewWatermark)
local Flags = require(script.Parent.Flags)
local SharedFlags = require(Parent.SharedFlags)
local UIBlox = require(Parent.UIBlox)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Images = UIBlox.App.ImageSet.Images
local u43 = Images["icons/controls/speakerMute"]
local u44 = Images["icons/controls/speaker"]
local u45 = Images["icons/actions/previewExpand"]
local u46 = Images["icons/actions/previewShrink"]
local u47 = Images["icons/controls/media-play-large"]
local u48 = Images["icons/controls/media-pause-large"]
local u49 = Images["icons/navigation/close"]
local u50 = Images["component_assets/circle_42_stroke_3"]
local u52 = Flags.GetFFlagEnableReportAdDropdown()
local u54 = Flags.GetEnableHideReportAdModalDuringScreenshot()
local FFlagFixReportAdInfoDuringRotation = Flags.FFlagFixReportAdInfoDuringRotation
local FFlagInExperienceUseAppStyleProvider = SharedFlags.FFlagInExperienceUseAppStyleProvider
local u61 = nil

if FFlagFixReportAdInfoDuringRotation then
    u61 = require(Parent.ArgCheck)
end

local ReportAdPopup = if not u52 then nil else require(Parent_2.ReportAdPopup)
local AdDropdownMenu = if not u52 then nil else require(Parent_2.AdDropdownMenu)
local AdsInteractivityTelemetry = require(Parent_2.AdsInteractivityTelemetry)
local u85 = Roact.PureComponent:extend("AdsInteractivityControls")

local function opacityToTransparency(a1) -- Line: 47
    return 1 - a1
end

local u91 = Flags.GetAdGuiInteractivityPixelsPerStud()

local function getAdornee(a1) -- Line: 54; types: a1: userdata
    if a1 == nil then
        return nil
    end

    if a1.Adornee ~= nil then
        return a1.Adornee
    end

    if a1.Parent ~= nil and a1.Parent:IsA("BasePart") then
        return a1.Parent
    end

    return nil
end

function u85.init(a1) -- Line: 69; upvalues: FadeController (val), Roact (val)
    if not game:GetEngineFeature("DeprecateCpv15") then
        a1.state = {
            isViewable = false,
            videoPlaying = false,
            isFullscreen = false,
            isClickToPlay = false,
            eudsaPromptActive = false,
            isDropDownOpen = false,
            isReportAdPopupOpen = false,
            hideLivePreviewWatermark = false,
            adUIType = Enum.AdUIType.None,
            adGuiRectStuds = Vector2.new(0, 0),
        }
    else
        a1.state = {
            isViewable = false,
            videoPlaying = false,
            isFullscreen = false,
            eudsaPromptActive = false,
            isDropDownOpen = false,
            isReportAdPopupOpen = false,
            hideLivePreviewWatermark = false,
            adUIType = Enum.AdUIType.None,
            adGuiRectStuds = Vector2.new(0, 0),
        }
    end

    local function onAdorneeChanged() -- Line: 97; upvalues: a1 (val)
        local v1 = {}
        local adGui = a1.props.adGui
        v1.adornee = if adGui ~= nil then
            if adGui.Adornee == nil then
                if adGui.Parent == nil then
                    nil
                else
                    if not adGui.Parent:IsA("BasePart") then nil else adGui.Parent
            else
                adGui.Adornee
        else
            nil

        a1:setState(v1)
    end

    a1.signalConnections = {
        (a1.props.adGui:GetPropertyChangedSignal("Adornee")):Connect(onAdorneeChanged),
        ((a1.props.adGui:GetPropertyChangedSignal("Parent")):Connect(onAdorneeChanged)),
    }

    a1.props.adGui.adGuiStateChanged:Connect(function(a1_2) -- Line: 108; upvalues: a1 (val)
        a1:setState(a1_2)
    end)

    a1.fadeController = FadeController.new()
    local v1, v2 = Roact.createBinding(1)
    a1.controlsOpacity = v1
    a1.updateControlsOpacity = v2

    a1.fadeController:subscribe(function(a1_2) -- Line: 115; upvalues: a1 (val)
        a1.updateControlsOpacity(a1_2)
    end)

    a1.props.adGui:forwardStateToLuaUI()
end

function u85.willUnmount(a1) -- Line: 122
    for i, v in ipairs(a1.signalConnections) do
        v:Disconnect()
    end
end

function u85.render(a1)
    -- Line: 128
    -- upvalues: u48 (val), u47 (val), u44 (val), u43 (val), u46 (val), u45 (val), Roact (val), u52 (val), u91 (val)
    -- upvalues: AdsInteractivityTelemetry (val), ReportAdPopup (val), u54 (val)
    -- upvalues: FFlagFixReportAdInfoDuringRotation (val), u61 (ref), AdDropdownMenu (val), AdLabel (val)
    -- upvalues: CircularButton (val), u49 (val), ImageSetLabel (val), u50 (val), LivePreviewWatermark (val)
    local v1, v2

    if not a1.props.adGui then
        return nil
    end

    local u8 = a1.state.adUIType == Enum.AdUIType.Video
    local v3 = a1.state.adUIType == Enum.AdUIType.None
    local u45_2 = nil

    if not game:GetEngineFeature("DeprecateCpv15") then
        if u8 then
            if not a1.state.isFullscreen then
                if not a1.state.isClickToPlay then
                    if a1.state.isFullscreen and a1.state.videoPlaying then
                        u45_2 = u48
                    end
                elseif not a1.state.isFullscreen then
                    u45_2 = u47
                elseif a1.state.isFullscreen and a1.state.videoPlaying then
                    u45_2 = u48
                end
            elseif not a1.state.videoPlaying then
                u45_2 = u47
            elseif not a1.state.isClickToPlay then
                if a1.state.isFullscreen and a1.state.videoPlaying then
                    u45_2 = u48
                end
            elseif not a1.state.isFullscreen then
                u45_2 = u47
            elseif a1.state.isFullscreen and a1.state.videoPlaying then
                u45_2 = u48
            end
        end
    elseif u8 and a1.state.isFullscreen then
        u45_2 = if not a1.state.videoPlaying then u47 else u48
    end

    local isFullscreen = u8 and a1.state.isFullscreen
    local v4 = if not game:GetEngineFeature("DeprecateCpv15") then
        u8
            and not a1.state.isFullscreen
                and not a1.state.isClickToPlay and a1.state.videoPlaying
    else
        u8 and not a1.state.isFullscreen and a1.state.videoPlaying
    local v5 = a1.state.volumeEnabled and u44 or u43
    local v6 = a1.state.isFullscreen and u46 or u45
    local v7 = Vector2.new(0.10038949275, 0.17847020934)

    if not a1.state.isFullscreen then
        v7 = v7 * 1.5
    end

    local v8 = a1.controlsOpacity:map(function(a1)
        -- Line: 174
        -- upvalues: u45_2 (ref), u47 (upval)
        -- types: a1: number
        if u45_2 == u47 then
            return true
        end

        local v1 = false

        if u45_2 ~= nil then
            v1 = a1 and a1 > 0
        end

        return v1
    end)

    if not a1.state.isViewable then
        v8 = false
    end

    local v9 = a1.controlsOpacity:map(function(a1)
        -- Line: 185
        -- upvalues: u45_2 (ref), u47 (upval)
        -- types: a1: number
        if u45_2 == u47 then
            return 0.19999999999999996
        end

        return 1 - a1 * 0.8
    end)
    local createElement = Roact.createElement
    local v10 = {
        ZOffset = 1,
        LightInfluence = 0,
        Brightness = 2,
        ZIndexBehavior = if not u52 then Enum.ZIndexBehavior.Global else Enum.ZIndexBehavior.Sibling,
        SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud,
        PixelsPerStud = u91,
    }
    local adGui = a1.props.adGui
    v10.Adornee = if adGui ~= nil then
        if adGui.Adornee == nil then
            if adGui.Parent == nil then
                nil
            else
                if not adGui.Parent:IsA("BasePart") then nil else adGui.Parent
        else
            adGui.Adornee
    else
        nil
    v10.Face = a1.props.adGui.Face
    v10.AlwaysOnTop = a1.state.isFullscreen
    local v11 = {}
    local createElement_2 = Roact.createElement
    local v12 = {
        Size = UDim2.fromOffset(a1.state.adGuiRectStuds.X * u91, a1.state.adGuiRectStuds.Y * u91),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.new(0, 0, 0),
    }
    v12.BackgroundTransparency = a1.controlsOpacity:map(function(a1)
        -- Line: 212
        -- upvalues: u45_2 (ref), u47 (upval)
        -- types: a1: number
        if u45_2 == u47 then
            return 0.7
        end

        return 1 - a1 * 0.3
    end)
    v12.Text = ""

    v12[Roact.Event.MouseMoved] = function(a1_2, a2)
        -- Line: 221
        -- upvalues: u8 (val), a1 (val)
        -- types: a1_2: userdata, a2: userdata
        if u8 and a1.state.isFullscreen then
            a1.fadeController:updateLastInputTime()
        end
    end

    v12[Roact.Event.Activated] = function(a1_2, a2)
        -- Line: 226
        -- upvalues: u52 (upval), a1 (val), AdsInteractivityTelemetry (upval), u8 (val)
        -- types: a1_2: userdata, a2: userdata
        if u52 and a1.state.isDropDownOpen then
            a1:setState({isDropDownOpen = false})
            a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayEventTriggered)
            a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayButtonClicked)
            AdsInteractivityTelemetry.logAdMenuEvent("close")

            return
        end

        if u8 then
            if a1.state.isFullscreen then
                if a1.state.videoPlaying then
                    if a2.UserInputType ~= Enum.UserInputType.Touch then
                        a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PauseButtonClicked)
                        return
                    end

                    if a1.fadeController:inProgress() and not a1.fadeController:isFading() then
                        a1.fadeController:skipToFade()
                        return
                    end

                    a1.fadeController:updateLastInputTime()

                    return
                end

                a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayButtonClicked)
            elseif a1.state.isViewable then
                a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.FullscreenButtonClicked)
            end
        end
    end

    local v13 = {}

    if not u52 or not ReportAdPopup or not a1.state.isReportAdPopupOpen then
        v1 = nil
    else
        local createElement_3 = Roact.createElement
        v2 = {
            showReportAdPopup = a1.state.isReportAdPopupOpen,
            onClose = function() -- Line: 264; upvalues: a1 (val)
                a1:setState({isReportAdPopupOpen = false})
            end,
            onOpen = if not u54 then
                nil
            else
                function() -- Line: 270; upvalues: a1 (val), AdsInteractivityTelemetry (upval)
                    a1:setState({isReportAdPopupOpen = true})
                    AdsInteractivityTelemetry.logReportAdEvent("open")
                end,
        }
        local SingleReportAdInfo = FFlagFixReportAdInfoDuringRotation
            and u61.isNotNil(a1.state.reportAdInfo, "reportAdInfo")
            or a1.props.adGui:GetSingleReportAdInfo()
        v2.adInfo = SingleReportAdInfo
        v1 = createElement_3(ReportAdPopup, v2) or nil
    end

    v13.AbuseReportingModal = v1
    v13.AdDropdownMenu = if not u52 or not AdDropdownMenu then
        nil
    else
        Roact.createElement(
            AdDropdownMenu,
            {
                showDropDownMenu = a1.state.isDropDownOpen,
                onWhyThisAdActivated = function() -- Line: 287; upvalues: a1 (val), AdsInteractivityTelemetry (upval)
                    a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.WhyThisAdClicked)
                    AdsInteractivityTelemetry.logWhyThisAdEvent()
                end,
                onReportAdActivated = function() -- Line: 292; upvalues: a1 (val)
                    a1:setState({isReportAdPopupOpen = true})
                end,
                transparency = 0.19999999999999996,
            }
        )
    v13.AdLabel = Roact.createElement(
        AdLabel,
        {
            onActivated = if not u52 then
                function() -- Line: 326; upvalues: a1 (val)
                    a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.AdLabelClicked)
                end
            else
                function()
                    -- Line: 302
                    -- upvalues: FFlagFixReportAdInfoDuringRotation (upval), a1 (val), AdsInteractivityTelemetry (upval)
                    if not FFlagFixReportAdInfoDuringRotation then
                        a1:setState({isDropDownOpen = not a1.state.isDropDownOpen})
                    else
                        local v1 = {isDropDownOpen = not a1.state.isDropDownOpen}

                        if not a1.state.isDropDownOpen then
                            v1.reportAdInfo = a1.props.adGui:GetSingleReportAdInfo()
                        end

                        a1:setState(v1)
                    end

                    if not a1.state.isDropDownOpen then
                        a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PauseEventTriggered)
                        a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PauseButtonClicked)
                    else
                        a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayEventTriggered)
                        a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayButtonClicked)
                    end

                    AdsInteractivityTelemetry.logAdMenuEvent(if not a1.state.isDropDownOpen then "close" else "open")
                end,
            isMenuOpen = a1.state.isDropDownOpen,
            Visible = not v3,
        }
    )
    local createElement_6 = Roact.createElement
    v2 = {
        HorizontalScale = 0.06884057971,
        Position = UDim2.fromScale(0.995, 0.005),
        AnchorPoint = Vector2.new(1, 0),
        ImageSize = UDim2.fromScale(0.8, 0.8),
        Image = u49,
        Visible = isFullscreen,
        Transparency = v9,
    }
    v2.AutoButtonColor = if not u52 then true else not a1.state.isDropDownOpen

    function v2.onActivated() -- Line: 341; upvalues: u52 (upval), a1 (val), AdsInteractivityTelemetry (upval)
        if u52 and a1.state.isDropDownOpen then
            a1:setState({isDropDownOpen = false})
            a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayEventTriggered)
            a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayButtonClicked)
            AdsInteractivityTelemetry.logAdMenuEvent("close")

            return
        end

        a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.CloseButtonClicked)
    end

    v13.CloseButton = createElement_6(CircularButton, v2)
    local createElement_7 = Roact.createElement
    v2 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(v7.X, v7.Y),
        Visible = v8,
    }
    v2.AutoButtonColor = if not u52 then true else not a1.state.isDropDownOpen

    v2[Roact.Event.Activated] = function()
        -- Line: 362
        -- upvalues: u52 (upval), a1 (val), AdsInteractivityTelemetry (upval), u45_2 (ref), u47 (upval), u48 (upval)
        if u52 and a1.state.isDropDownOpen then
            a1:setState({isDropDownOpen = false})
            a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayEventTriggered)
            a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayButtonClicked)
            AdsInteractivityTelemetry.logAdMenuEvent("close")

            return
        end

        if u45_2 == u47 then
            a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayButtonClicked)
            return
        end

        if u45_2 == u48 then
            a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PauseButtonClicked)
        end
    end

    v13.PlayPauseButton = createElement_7(
        "ImageButton",
        v2,
        {
            circle = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Image = u50,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    ImageTransparency = v9,
                }
            ),
            icon = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Image = u45_2,
                    Size = UDim2.fromScale(0.6, 0.6),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    ImageTransparency = v9,
                }
            ),
        }
    )
    local createElement_10 = Roact.createElement
    v2 = {
        HorizontalScale = 0.12,
        Visible = v4,
        Position = UDim2.fromScale(0.075, 0.75),
        Image = v5,
        ImageSize = UDim2.fromScale(0.8, 0.8),
    }
    v2.AutoButtonColor = if not u52 then true else not a1.state.isDropDownOpen

    function v2.onActivated() -- Line: 404; upvalues: u52 (upval), a1 (val), AdsInteractivityTelemetry (upval)
        if u52 and a1.state.isDropDownOpen then
            a1:setState({isDropDownOpen = false})
            a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayEventTriggered)
            AdsInteractivityTelemetry.logAdMenuEvent("close")

            return
        end

        a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.VolumeButtonClicked)
    end

    v2.Transparency = 0.19999999999999996
    v13.VolumeButton = createElement_10(CircularButton, v2)
    local createElement_11 = Roact.createElement
    v2 = {
        HorizontalScale = 0.12,
        Visible = v4,
        Position = UDim2.fromScale(0.87625, 0.75),
        AnchorPoint = Vector2.new(1, 0),
        Image = v6,
        ImageSize = UDim2.fromScale(0.7, 0.7),
    }
    v2.AutoButtonColor = if not u52 then true else not a1.state.isDropDownOpen

    function v2.onActivated() -- Line: 426; upvalues: u52 (upval), a1 (val), AdsInteractivityTelemetry (upval)
        if u52 and a1.state.isDropDownOpen then
            a1:setState({isDropDownOpen = false})
            a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.PlayEventTriggered)
            AdsInteractivityTelemetry.logAdMenuEvent("close")

            return
        end

        a1.props.adGui:HandleLuaUIEvent(Enum.AdUIEventType.FullscreenButtonClicked)
    end

    v2.Transparency = 0.19999999999999996
    v13.FullscreenButton = createElement_11(CircularButton, v2)
    v13.LivePreviewWatermark = Roact.createElement(
        LivePreviewWatermark,
        {IsVisible = not a1.state.hideLivePreviewWatermark} or nil
    )
        or nil
    v11.InteractiveArea = createElement_2("TextButton", v12, v13)

    return (createElement("SurfaceGui", v10, v11))
end

if FFlagInExperienceUseAppStyleProvider then
    return function(a1) -- Line: 448; upvalues: Roact (val), AppStyleProvider (val), ColorMode (val), u85 (val)
        return Roact.createElement(
            AppStyleProvider,
            {style = {themeName = ColorMode.Dark}},
            {AdsInteractivityControls = Roact.createElement(u85, a1)}
        )
    end
end

return u85