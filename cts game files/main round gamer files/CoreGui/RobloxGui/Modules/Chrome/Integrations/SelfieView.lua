-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.SelfieView
-- Decompile time: 11.26 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local VideoCaptureService = game:GetService("VideoCaptureService")
local FaceAnimatorService = game:GetService("FaceAnimatorService")
local SocialService = game:GetService("SocialService")
local StarterGui = game:GetService("StarterGui")
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local MappedSignal = ChromeUtils.MappedSignal
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local TopBar = RobloxGui.Modules.TopBar
local Constants = require(TopBar.Constants)
local u63 = Constants.ApplyDisplayScale(Constants.TopBarHeight)
local SelfieView = Chrome.Parent.SelfieView
local GetFFlagChromeSelfViewIgnoreCoreGui = require(Chrome.Flags.GetFFlagChromeSelfViewIgnoreCoreGui)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(Chrome.ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagUseUIOverlayForCloudPlay = SharedFlags.FFlagUseUIOverlayForCloudPlay
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local InExperienceCloudPlay = require(CorePackages.Workspace.Packages.InExperienceCloudPlay)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local u100 = require(SelfieView)
local FaceChatUtils = require(SelfieView.Utils.FaceChatUtils)
local SizingUtils = require(SelfieView.Utils.SizingUtils)
local SelfieViewPolicy = require(SelfieView.Utils.SelfieViewPolicy)
local AvailabilitySignalState = require(Chrome.ChromeShared.Service.ChromeUtils).AvailabilitySignalState
local WindowSizeSignal = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local ViewportUtil = require(Chrome.ChromeShared.Service.ViewportUtil)
local v1 = SizingUtils.getSize(ViewportUtil.screenSize:get(), false)
local u145 = WindowSizeSignal.new(v1.X, v1.Y)
local Constants_2 = require(Chrome.ChromeShared.Unibar.Constants)
local FFlagSelfieViewUseExtractedModules = require(RobloxGui.Modules.Flags.FFlagSelfieViewUseExtractedModules)
local getSelfieViewAvailability = require(SelfieView.Utils.getSelfieViewAvailability)
local getSelfViewCornerPosition = require(SelfieView.Utils.getSelfViewCornerPosition)
local u170 = require(RobloxGui.Modules.SelfView.Analytics).new()
local SELFIE_VIEW_ID = Constants_2.SELFIE_VIEW_ID
local v2 = if not FFlagUseUIOverlayForCloudPlay then
    nil
else
    if not FFlagAllowGrayUnsupportedFeatures then nil else InExperienceCloudPlay.getCloudClientService()
local IsCloudClient = false

if v2 ~= nil then
    IsCloudClient = v2.IsCloudClient
end

local u196 = MappedSignal.new(
    Service:onIntegrationStatusChanged(),
    function() -- Line: 70; upvalues: Service (val), SELFIE_VIEW_ID (val)
        return Service:isWindowOpen(SELFIE_VIEW_ID)
    end
)
local v3 = nil
local v4 = nil
local v5 = {
    label = "CoreScripts.TopBar.SelfViewLabel",
    windowDefaultOpen = false,
    draggable = true,
    cachePosition = true,
    id = SELFIE_VIEW_ID,
    sideSheetPlacement = SideSheetPlacement.BelowFold,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
    windowSize = u145,
    initialAvailability = AvailabilitySignalState.Unavailable,
    persistWindowState = not IsCloudClient,
    activated = function() -- Line: 90; upvalues: Service (val), SELFIE_VIEW_ID (val)
        Service:toggleWindow(SELFIE_VIEW_ID)
    end,
    disabledActivated = if not IsCloudClient then
        nil
    else
        function() -- Line: 66; upvalues: InExperienceCloudPlay (val)
            InExperienceCloudPlay.showUnsupportedFeatureSnackbar("SelfView")
        end,
    isActivated = u196,
    isDisabled = if not IsCloudClient then nil else true,
}
local v6 = {
    Icon = function(a1)
        -- Line: 99
        -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants_2 (val)
        -- upvalues: React (val), CommonIcon (val), u196 (val), u100 (val), Service (val), SELFIE_VIEW_ID (val)
        local ICON_SIZE = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
            Constants_2.ICON_SIZE
        else
            UnibarStyle.use().ICON_SIZE
        local createElement = React.createElement
        local v1 = {BackgroundTransparency = 1, Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE)}
        local v2 = {(CommonIcon("icons/controls/selfieOff", "icons/controls/selfie", u196))}
        v2.CameraStatusDot = if not u100.useCameraOn() or Service:isWindowOpen(SELFIE_VIEW_ID) then
            nil
        else
            React.createElement(
                u100.CameraStatusDot,
                {ZIndex = 2, Position = UDim2.fromScale(0.8, 0.7)}
            )

        return createElement(
            "Frame",
            v1,
            v2,
            {}
        )
    end,
    Window = function(a1) -- Line: 121; upvalues: Service (val), SELFIE_VIEW_ID (val), React (val), u100 (val), u145 (val)
        local v1 = Service:dragConnection(SELFIE_VIEW_ID)
        local createElement = React.createElement
        local Window = u100.Window
        local v2 = {id = SELFIE_VIEW_ID, windowSize = u145}
        local v3 = false

        if v1 ~= nil then
            v3 = v1.connection ~= nil
        end

        v2.isDraggedOut = v3

        return createElement(
            Window,
            v2,
            {}
        )
    end,
}
v5.components = v6
local u304 = Service:register(v5)

ViewportUtil.screenSize:connect(
    function(a1) -- Line: 133; upvalues: Service (val), SELFIE_VIEW_ID (val), SizingUtils (val), u145 (val)
        if not Service:isWindowOpen(SELFIE_VIEW_ID) then
            local v1 = SizingUtils.getSize(a1, u145:getIsLarge())
            u145:requestSize(v1.X, v1.Y)
        end
    end,
    true
)

local function v7()
    -- Line: 140
    -- upvalues: StarterGui (val), FFlagSelfieViewUseExtractedModules (val), GetFFlagChromeSelfViewIgnoreCoreGui (val)
    -- upvalues: FaceChatUtils (val), getSelfieViewAvailability (val), IsCloudClient (val), u304 (val)
    local v1
    local CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.SelfView)

    if FFlagSelfieViewUseExtractedModules then
        v1 = GetFFlagChromeSelfViewIgnoreCoreGui()

        if not v1 and not CoreGuiEnabled and FaceChatUtils.isCameraOn() then
            FaceChatUtils.toggleVideoAnimation()
        end

        local v2 = {
            coreGuiEnabled = CoreGuiEnabled,
            ignoreCoreGui = v1,
            isUnsupportedInCloudPlay = IsCloudClient,
        }
        v2.permissions = if v1 then
            if IsCloudClient then nil else FaceChatUtils.getPermissions()
        else
            if not CoreGuiEnabled then
                nil
            else
                if IsCloudClient then nil else FaceChatUtils.getPermissions()

        if getSelfieViewAvailability(v2) == "available" then
            u304.availability:available()
            return
        end

        u304.availability:unavailable()

        return
    end

    if not GetFFlagChromeSelfViewIgnoreCoreGui() and not CoreGuiEnabled then
        if FaceChatUtils.isCameraOn() then
            FaceChatUtils.toggleVideoAnimation()
        end

        u304.availability:unavailable()

        return
    end

    if IsCloudClient then
        u304.availability:available()
        return
    end

    v1 = FaceChatUtils.getPermissions()
    local placeCamEnabled = v1.placeCamEnabled or v1.placeMicEnabled
    local userCamEligible = v1.userCamEligible or v1.userMicEligible

    if placeCamEnabled and userCamEligible then
        u304.availability:available()
        return
    end

    u304.availability:unavailable()
end

function v5() -- Line: 196; upvalues: FaceChatUtils (val), u170 (val)
    local v1 = FaceChatUtils.getPermissions()
    u170:reportExperienceSettings(true, v1.placeCamEnabled, v1.placeMicEnabled)
    u170:reportUserAccountSettings(v1.userCamEnabled, v1.userMicEnabled)
end

if FFlagEnableConsoleExpControls and not IsCloudClient then
    v6 = SelfieViewPolicy.PolicyImplementation.read()

    if not (if not v6 then false else SelfieViewPolicy.Mapper(v6).eligibleForSelfieViewFeature()) then
        u304.availability:forceUnavailable()
    end
end

if game:GetEngineFeature("VideoCaptureService") then
    v7()
    VideoCaptureService.Started:Connect(v7)
    VideoCaptureService.Stopped:Connect(v7)
    VideoCaptureService.DevicesChanged:Connect(v7)
    ;(FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled")):Connect(v7)
    ;(FaceAnimatorService:GetPropertyChangedSignal("AudioAnimationEnabled")):Connect(v7)

    v6 = FaceChatUtils.getPermissions()
    u170:reportExperienceSettings(true, v6.placeCamEnabled, v6.placeMicEnabled)
    u170:reportUserAccountSettings(v6.userCamEnabled, v6.userMicEnabled)
end

StarterGui.CoreGuiChangedSignal:Connect(v7)

if game:GetEngineFeature("EnableSelfViewToggleApi") then
    if v3 then
        v3:Disconnect()
    end

    if v4 then
        v4:Disconnect()
    end

    SocialService.SelfViewVisible:Connect(function(a1)
        -- Line: 234
        -- upvalues: IsCloudClient (val), Constants (val), Service (val), SELFIE_VIEW_ID (val), u145 (val)
        -- upvalues: ViewportUtil (val), FFlagSelfieViewUseExtractedModules (val), getSelfViewCornerPosition (val)
        -- upvalues: u63 (val), Constants_2 (val)
        if IsCloudClient then
            return
        end

        local v1 = Constants.ApplyDisplayScale(Constants.ScreenSideOffset)

        if not Service:isWindowOpen(SELFIE_VIEW_ID) then
            local v2 = u145:get()
            local v3 = ViewportUtil.screenSize:get()
            local v4 = nil

            if FFlagSelfieViewUseExtractedModules then
                v4 = getSelfViewCornerPosition(
                    a1,
                    {
                        screenSize = v3,
                        windowSize = v2,
                        topBarHeight = u63,
                        screenSideOffset = v1,
                        windowPadding = Constants_2.WINDOW_DEFAULT_PADDING,
                    }
                )
            elseif a1 == Enum.SelfViewPosition.TopLeft then
                v4 = UDim2.fromOffset(v1, Constants_2.WINDOW_DEFAULT_PADDING)
            elseif a1 == Enum.SelfViewPosition.TopRight then
                v4 = UDim2.fromOffset(v3.X - (v2.X.Offset + v1), Constants_2.WINDOW_DEFAULT_PADDING)
            elseif a1 == Enum.SelfViewPosition.BottomLeft then
                v4 = UDim2.fromOffset(v1, v3.Y - (u63 + v2.Y.Offset + Constants_2.WINDOW_DEFAULT_PADDING))
            elseif a1 == Enum.SelfViewPosition.BottomRight then
                v4 = UDim2.fromOffset(v3.X - (v2.X.Offset + v1), v3.Y - (u63 + v2.Y.Offset + Constants_2.WINDOW_DEFAULT_PADDING))
            end

            Service:toggleWindow(SELFIE_VIEW_ID)

            if v4 then
                Service:updateWindowPosition(SELFIE_VIEW_ID, v4)
            end
        end
    end)

    SocialService.SelfViewHidden:Connect(function() -- Line: 279; upvalues: Service (val), SELFIE_VIEW_ID (val)
        if Service:isWindowOpen(SELFIE_VIEW_ID) then
            Service:toggleWindow(SELFIE_VIEW_ID)
        end
    end)
end

return u304