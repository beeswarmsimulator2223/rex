-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CaptureService.PromptConnections
-- Decompile time: 7.19 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local CaptureService = require(Parent_2.Services.CaptureService)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local ReactUtils = require(Parent.ReactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEventConnection = ReactUtils.useEventConnection
local CapturesPolicy = require(Parent_2.App.CapturesPolicy)
local PromptTriggered = require(Parent_2.Actions.PromptTriggered)
local PromptType = require(Parent_2.Enums.PromptType)

require(Parent_2.Types)

local ToastTriggered = require(Parent_2.Actions.ToastTriggered)
local CapturesToastType = require(Parent_2.Enums.CapturesToastType)
local CaptureType = require(Parent_2.Enums.CaptureType)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local FFlagCapturesEnableDownloadPromptForU13 = require(Parent_2.Flags.FFlagCapturesEnableDownloadPromptForU13)

return (CapturesPolicy.connect(function(a1) -- Line: 105
    return {enableShareCaptureCTA = a1.enableShareCaptureCTA()}
end)(function(a1)
    -- Line: 30
    -- upvalues: useDispatch (val), React (val), PromptTriggered (val), PromptType (val), useEventConnection (val)
    -- upvalues: CaptureService (val), FFlagCapturesEnableDownloadPromptForU13 (val)
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureType (val), ToastTriggered (val)
    -- upvalues: CapturesToastType (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1 = React.useCallback(
        function(a1, a2)
            -- Line: 33
            -- upvalues: u2 (val), PromptTriggered (upval), PromptType (upval)
            -- types: a1: number, a2: table
            local v1 = {contents = a2}
            u2(PromptTriggered(a1, PromptType.SaveCaptures, v1))
        end,
        {}
    )

    useEventConnection(CaptureService.OpenSaveCapturesPrompt, v1)

    local useCallback_2 = React.useCallback
    local v2 = {a1.enableShareCaptureCTA}
    local v3 = useCallback_2(
        function(a1_2, a2, a3)
            -- Line: 43
            -- upvalues: FFlagCapturesEnableDownloadPromptForU13 (upval), a1 (val), u2 (val), PromptTriggered (upval)
            -- upvalues: PromptType (upval), CaptureService (upval)
            -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), CaptureType (upval)
            -- upvalues: ToastTriggered (upval), CapturesToastType (upval)
            -- types: a1_2: number, a2: userdata, a3: string
            local v1 = {
                content = a2,
                isU13LocalSavePrompt = FFlagCapturesEnableDownloadPromptForU13 and not a1.enableShareCaptureCTA,
                launchData = a3,
            }
            local u11 = nil

            if FFlagCapturesEnableDownloadPromptForU13 then
                u2(PromptTriggered(a1_2, PromptType.ShareCapture, v1))
            elseif not a1.enableShareCaptureCTA then
                u11 = (CaptureService.CaptureSavedInternal:Connect(function(a1)
                    -- Line: 55
                    -- upvalues: a2 (val), FFlagEnableCapturesGalleryRetrievalCoreScript (upval), CaptureType (upval)
                    -- upvalues: u11 (ref), CaptureService (upval), u2 (upval), ToastTriggered (upval)
                    -- upvalues: CapturesToastType (upval)
                    if a2.Object ~= nil then
                        if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                            if a1.type == CaptureType.Video
                                and a1.videoCapture.CaptureTime ~= a2.Object.CaptureTime then
                                return
                            end
                        elseif a1.CaptureTime ~= a2.Object.CaptureTime then
                            return
                        end
                    end

                    local videoCapture = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                        if a1.type ~= CaptureType.Video then
                            a1.filePath
                        else
                            a1.videoCapture
                    else
                        a1

                    if u11 then
                        u11:Disconnect()
                    end

                    CaptureService:SaveCapturesToExternalStorageAsync({videoCapture})

                    u2(
                        ToastTriggered(
                            CapturesToastType.CaptureSavedToDevice,
                            {captureInfo = videoCapture}
                        )
                    )
                end))
                CaptureService:GetCaptureFilePathAsync(a2)
            else
                u2(PromptTriggered(a1_2, PromptType.ShareCapture, v1))
            end
        end,
        v2
    )

    useEventConnection(CaptureService.OpenShareCapturePrompt, v3)

    local v4 = React.useCallback(
        function(a1, a2) -- Line: 93; upvalues: u2 (val), PromptTriggered (upval), PromptType (upval)
            u2(
                PromptTriggered(
                    a1,
                    PromptType.CapturePermissions,
                    {}
                )
            )
        end,
        {}
    )

    if game:GetEngineFeature("CaptureServiceGalleryPermissionPrompt") then
        useEventConnection(CaptureService.OpenCapturePermissionsPrompt, v4)
    end

    return React.createElement(
        React.Fragment,
        {},
        {}
    )
end))