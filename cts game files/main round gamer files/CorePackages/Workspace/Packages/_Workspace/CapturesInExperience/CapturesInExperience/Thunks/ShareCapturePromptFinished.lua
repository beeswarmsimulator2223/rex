-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.ShareCapturePromptFinished
-- Decompile time: 5.63 ms

local Parent = script.Parent.Parent
local CaptureService = require(Parent.Services.CaptureService)
local ExternalShareSourceType = require(Parent.Enums.ExternalShareSourceType)
local PromptDismissed = require(Parent.Actions.PromptDismissed)
local ShareCapture = require(Parent.Thunks.ShareCapture)
local ToastTriggered = require(Parent.Actions.ToastTriggered)
local CapturesToastType = require(Parent.Enums.CapturesToastType)
local CaptureType = require(Parent.Enums.CaptureType)

require(Parent.Types)

local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: PromptDismissed (val), CaptureService (val), FFlagEnableCapturesGalleryRetrievalCoreScript (val)
    -- upvalues: CaptureType (val), ToastTriggered (val), CapturesToastType (val), ShareCapture (val)
    -- upvalues: ExternalShareSourceType (val)
    -- types: a3: boolean
    return function(a1_2)
        -- Line: 19
        -- upvalues: PromptDismissed (upval), a1 (val), a3 (val), a2 (val), CaptureService (upval)
        -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), CaptureType (upval), ToastTriggered (upval)
        -- upvalues: CapturesToastType (upval), ShareCapture (upval), ExternalShareSourceType (upval)
        a1_2:dispatch((PromptDismissed(a1)))

        if a3 then
            if not a2.isU13LocalSavePrompt then
                task.spawn(function()
                    -- Line: 65
                    -- upvalues: CaptureService (upval), a2 (upval)
                    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), CaptureType (upval), a1_2 (val)
                    -- upvalues: ShareCapture (upval), ExternalShareSourceType (upval)
                    local Object
                    local CaptureFilePathAsync = CaptureService:GetCaptureFilePathAsync(a2.content)
                    local content_2 = a2.content
                    local v1 = false

                    if content_2.Object ~= nil then
                        v1 = content_2.Object:IsA("VideoCapture")
                    end

                    if not FFlagEnableCapturesGalleryRetrievalCoreScript or content_2.Object == nil then
                        local v2 = {
                            contentId = content_2.Uri or "rbxtemp://0",
                            filePath = if not v1 then CaptureFilePathAsync else "",
                        }
                        local Video = if not v1 then CaptureType.Screenshot else CaptureType.Video
                        v2.type = Video
                        v2.videoCapture = if not v1 then nil else content_2.Object
                        Object = v2
                    else
                        Object = content_2.Object
                    end

                    a1_2:dispatch((ShareCapture(Object, ExternalShareSourceType.Prompt, a2.launchData)))
                end)
            else
                task.spawn(function()
                    -- Line: 24
                    -- upvalues: a2 (upval), CaptureService (upval)
                    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), CaptureType (upval), a1_2 (val)
                    -- upvalues: ToastTriggered (upval), CapturesToastType (upval)
                    local content = a2.content
                    local u2 = nil
                    u2 = (CaptureService.CaptureSavedInternal:Connect(function(a1)
                        -- Line: 28
                        -- upvalues: content (val), FFlagEnableCapturesGalleryRetrievalCoreScript (upval)
                        -- upvalues: CaptureType (upval), u2 (ref), CaptureService (upval), a1_2 (upval)
                        -- upvalues: ToastTriggered (upval), CapturesToastType (upval)
                        if content.Object ~= nil then
                            if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                                if a1.type == CaptureType.Video
                                    and a1.videoCapture.CaptureTime ~= content.Object.CaptureTime then
                                    return
                                end
                            elseif a1.CaptureTime ~= content.Object.CaptureTime then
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

                        if u2 then
                            u2:Disconnect()
                        end

                        CaptureService:SaveCapturesToExternalStorageAsync({videoCapture})

                        a1_2:dispatch(
                            (ToastTriggered(
                                CapturesToastType.CaptureSavedToDevice,
                                {captureInfo = videoCapture}
                            ))
                        )
                    end))

                    CaptureService:GetCaptureFilePathAsync(a2.content)
                end)
            end
        end

        CaptureService:OnSharePromptFinished(a1, a3)
    end
end