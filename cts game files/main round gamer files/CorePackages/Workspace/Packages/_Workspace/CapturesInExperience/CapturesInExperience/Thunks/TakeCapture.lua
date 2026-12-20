-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.TakeCapture
-- Decompile time: 13.94 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local CaptureService = require(Parent_2.Services.CaptureService)
local canCreateMoments = require(Parent_2.Utils.canCreateMoments)
local captureGenerations = require(Parent_2.Utils.captureGenerations)
local captureSnapshotTree = require(Parent_2.Scene3DSnapshot.captureSnapshotTree).captureSnapshotTree
local CapturesToastType = require(Parent_2.Enums.CapturesToastType)
local CheckMomentsEligibility = require(Parent_2.Thunks.CheckMomentsEligibility)
local Constants = require(Parent_2.Constants)
local getAvatarAssets = require(Parent_2.Utils.getAvatarAssets)
local getScreenshotHud = require(Parent_2.Utils.getScreenshotHud)
local getUserMetadata = require(Parent_2.Utils.getUserMetadata)
local isEligibleForMoments = require(Parent_2.Utils.isEligibleForMoments)
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local logCaptureEndLayerExposure = require(Parent_2.Utils.logCaptureEndLayerExposure)
local LogCaptureEndExposureWhenEligible = require(Parent_2.Thunks.LogCaptureEndExposureWhenEligible)
local OverlayActivated = require(Parent_2.Actions.OverlayActivated)
local OverlayDeactivated = require(Parent_2.Actions.OverlayDeactivated)
local OverlayFlashActivated = require(Parent_2.Actions.OverlayFlashActivated)
local OverlayFlashDeactivated = require(Parent_2.Actions.OverlayFlashDeactivated)
local pendingCaptureToastAction = require(Parent_2.Utils.pendingCaptureToastAction)
local removeCoreUI = require(Parent_2.Utils.removeCoreUI)
local saveSnapshotWithScreenshot = require(Parent_2.Scene3DSnapshot.saveSnapshotWithScreenshot)
local ToastTriggered = require(Parent_2.Actions.ToastTriggered)

require(Parent_2.Types)

local FStringSocialCaptureTakenIXPLayer = require(Parent.SharedFlags).FStringSocialCaptureTakenIXPLayer
local FFlagBuildExperienceInGameCaptureToChat = require(Parent.SharedFlags).FFlagBuildExperienceInGameCaptureToChat
local FFlagMomentsCaptureEndIxpEnabled = require(Parent_2.Flags.FFlagMomentsCaptureEndIxpEnabled)
local FFlagCapturesInExpAttachScene3DSnapshot = require(Parent_2.Flags.FFlagCapturesInExpAttachScene3DSnapshot)
local FFlagCapturesInExpLazyMomentsEligibility = require(Parent_2.Flags.FFlagCapturesInExpLazyMomentsEligibility)
local u135 = game:DefineFastFlag("DebugAPPEXP4747B", false)

local function saveScreenshotCapture(a1)
    -- Line: 52
    -- upvalues: FFlagCapturesInExpAttachScene3DSnapshot (val), CaptureService (val), saveSnapshotWithScreenshot (val)
    -- types: a1: string?
    if FFlagCapturesInExpAttachScene3DSnapshot then
        return saveSnapshotWithScreenshot.listen(if a1 ~= nil then CaptureService:SaveScreenshotCaptureWithId(a1) else CaptureService:SaveScreenshotCaptureWithId())
    end

    if a1 ~= nil then
        CaptureService:SaveScreenshotCapture(a1)
    else
        CaptureService:SaveScreenshotCapture()
    end

    return nil
end

local function hideGui(a1) -- Line: 68; upvalues: GuiService (val)
    if GuiService:GetGuiIsVisible(a1) then
        GuiService:ToggleGuiIsVisibleForCaptures(a1)
    end
end

local function showGui(a1) -- Line: 74; upvalues: GuiService (val)
    if not GuiService:GetGuiIsVisible(a1) then
        GuiService:ToggleGuiIsVisibleForCaptures(a1)
    end
end

local function hidePlayerGui() -- Line: 80; upvalues: GuiService (val)
    if GuiService:GetGuiIsVisible(Enum.GuiType.Custom) then
        GuiService:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
    end
end

local function showPlayerGui() -- Line: 86; upvalues: GuiService (val)
    if not GuiService:GetGuiIsVisible(Enum.GuiType.Custom) then
        GuiService:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
    end
end

return function(a1)
    -- Line: 92
    -- upvalues: FFlagBuildExperienceInGameCaptureToChat (val), pendingCaptureToastAction (val), ToastTriggered (val)
    -- upvalues: CapturesToastType (val), FFlagCapturesInExpLazyMomentsEligibility (val), captureGenerations (val)
    -- upvalues: canCreateMoments (val), CheckMomentsEligibility (val), UserInputService (val), getScreenshotHud (val)
    -- upvalues: u135 (val), GuiService (val), removeCoreUI (val), OverlayActivated (val), CaptureService (val)
    -- upvalues: getAvatarAssets (val), getUserMetadata (val), FFlagCapturesInExpAttachScene3DSnapshot (val)
    -- upvalues: saveSnapshotWithScreenshot (val), saveScreenshotCapture (val), HttpService (val)
    -- upvalues: OverlayFlashActivated (val), captureSnapshotTree (val), OverlayFlashDeactivated (val)
    -- upvalues: OverlayDeactivated (val), IXPServiceWrapper (val), FStringSocialCaptureTakenIXPLayer (val)
    -- upvalues: FFlagMomentsCaptureEndIxpEnabled (val), LogCaptureEndExposureWhenEligible (val)
    -- upvalues: isEligibleForMoments (val), Constants (val), logCaptureEndLayerExposure (val)
    return function(a1_2)
        -- Line: 93
        -- upvalues: FFlagBuildExperienceInGameCaptureToChat (upval), pendingCaptureToastAction (upval), a1 (val)
        -- upvalues: ToastTriggered (upval), CapturesToastType (upval), FFlagCapturesInExpLazyMomentsEligibility (upval)
        -- upvalues: captureGenerations (upval), canCreateMoments (upval), CheckMomentsEligibility (upval)
        -- upvalues: UserInputService (upval), getScreenshotHud (upval), u135 (upval), GuiService (upval)
        -- upvalues: removeCoreUI (upval), OverlayActivated (upval), CaptureService (upval), getAvatarAssets (upval)
        -- upvalues: getUserMetadata (upval), FFlagCapturesInExpAttachScene3DSnapshot (upval)
        -- upvalues: saveSnapshotWithScreenshot (upval), saveScreenshotCapture (upval), HttpService (upval)
        -- upvalues: OverlayFlashActivated (upval), captureSnapshotTree (upval), OverlayFlashDeactivated (upval)
        -- upvalues: OverlayDeactivated (upval), IXPServiceWrapper (upval), FStringSocialCaptureTakenIXPLayer (upval)
        -- upvalues: FFlagMomentsCaptureEndIxpEnabled (upval), LogCaptureEndExposureWhenEligible (upval)
        -- upvalues: isEligibleForMoments (upval), Constants (upval), logCaptureEndLayerExposure (upval)
        local v1
        local v2 = false
        local v3 = false

        if FFlagBuildExperienceInGameCaptureToChat then
            pendingCaptureToastAction.set(if not a1 then nil else a1.toastAction)
        end

        a1_2:dispatch((ToastTriggered(CapturesToastType.None)))

        local v4 = nil

        if FFlagCapturesInExpLazyMomentsEligibility then
            v4 = captureGenerations.startScreenshot()

            if canCreateMoments() then
                a1_2:dispatch((CheckMomentsEligibility(game.GameId)))
            end
        end

        local OverrideMouseIconBehavior = UserInputService.OverrideMouseIconBehavior
        UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
        local v5 = getScreenshotHud()

        if not u135 then
            if not v5 or v5.HidePlayerGuiForCaptures then
                if GuiService:GetGuiIsVisible(Enum.GuiType.Custom) then
                    GuiService:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
                end

                v3 = true
            end
        end

        local v6 = nil

        if not u135 then
            if not v5 or v5.HideCoreGuiForCaptures then
                v6 = removeCoreUI()
                v2 = true
            end

            local CustomBillboards = Enum.GuiType.CustomBillboards

            if GuiService:GetGuiIsVisible(CustomBillboards) then
                GuiService:ToggleGuiIsVisibleForCaptures(CustomBillboards)
            end

            local PlayerNameplates = Enum.GuiType.PlayerNameplates

            if GuiService:GetGuiIsVisible(PlayerNameplates) then
                GuiService:ToggleGuiIsVisibleForCaptures(PlayerNameplates)
            end
        end

        a1_2:dispatch((OverlayActivated()))
        CaptureService:OnCaptureBegan()
        task.wait(0.1)

        local v7 = getAvatarAssets()
        local v8 = getUserMetadata()

        if next(v7) ~= nil or next(v8) ~= nil then
            local v9 = {
                avatarItems = if next(v7) == nil then nil else v7,
                userMetadata = if next(v8) == nil then nil else v8,
            }
            v1 = saveScreenshotCapture(HttpService:JSONEncode(v9))
        elseif not FFlagCapturesInExpAttachScene3DSnapshot then
            CaptureService:SaveScreenshotCapture()

            v1 = nil
        else
            local v10 = CaptureService:SaveScreenshotCaptureWithId()
            v1 = saveSnapshotWithScreenshot.listen(v10)
        end

        task.wait()
        a1_2:dispatch((OverlayFlashActivated()))

        if FFlagCapturesInExpAttachScene3DSnapshot and v1 ~= nil then
            task.wait()
            task.wait()

            local success, err = pcall(captureSnapshotTree)

            if not success then
                warn("captureSnapshotTree failed with error:", err)

                err = nil
            end

            v1.attach(err)
        end

        task.wait(0.5)
        CaptureService:OnCaptureEnded()
        a1_2:dispatch((OverlayFlashDeactivated()))
        a1_2:dispatch((OverlayDeactivated()))

        UserInputService.OverrideMouseIconBehavior = OverrideMouseIconBehavior

        if v3 and not GuiService:GetGuiIsVisible(Enum.GuiType.Custom) then
            GuiService:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
        end

        if v2 then
            v6()
        end

        local CustomBillboards_2 = Enum.GuiType.CustomBillboards

        if not GuiService:GetGuiIsVisible(CustomBillboards_2) then
            GuiService:ToggleGuiIsVisibleForCaptures(CustomBillboards_2)
        end

        local PlayerNameplates_2 = Enum.GuiType.PlayerNameplates

        if not GuiService:GetGuiIsVisible(PlayerNameplates_2) then
            GuiService:ToggleGuiIsVisibleForCaptures(PlayerNameplates_2)
        end

        IXPServiceWrapper:LogUserLayerExposure(FStringSocialCaptureTakenIXPLayer)

        if FFlagCapturesInExpLazyMomentsEligibility then
            if not FFlagMomentsCaptureEndIxpEnabled then
                return
            end

            a1_2:dispatch((LogCaptureEndExposureWhenEligible(v4)))

            return
        end

        if FFlagMomentsCaptureEndIxpEnabled
            and isEligibleForMoments((a1_2:getState())[Constants.RoduxKey].MomentsEligibility) then
            logCaptureEndLayerExposure()
        end
    end
end