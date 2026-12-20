-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.CreateMoment
-- Decompile time: 4.15 ms

local CaptureService = game:GetService("CaptureService")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local ToastTriggered = require(Parent.Actions.ToastTriggered)
local CapturesToastType = require(Parent.Enums.CapturesToastType)
local FFlagCapturesInExpUseMomentsCreation = require(Parent.Flags.FFlagCapturesInExpUseMomentsCreation)
local FFlagCapturesInExpMomentFailedToast = require(Parent.Flags.FFlagCapturesInExpMomentFailedToast)

if FFlagCapturesInExpUseMomentsCreation then
    local MomentsCreation = require(Parent_2.MomentsCreation)
    require(Parent_2.MomentsTypes)

    local publishMomentWithTags = MomentsCreation.publishMomentWithTags

    return function(a1, a2, a3, a4, a5, a6)
        -- Line: 18
        -- upvalues: FFlagCapturesInExpMomentFailedToast (val), ToastTriggered (val), CapturesToastType (val)
        -- upvalues: publishMomentWithTags (val)
        -- types: a1: userdata, a4: string?, a5: number?, a6: boolean?
        return function(a1_2)
            -- Line: 26
            -- upvalues: FFlagCapturesInExpMomentFailedToast (upval), ToastTriggered (upval), CapturesToastType (upval)
            -- upvalues: publishMomentWithTags (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val), a6 (val)
            local v1 = if not FFlagCapturesInExpMomentFailedToast then
                nil
            else
                function() -- Line: 28; upvalues: a1_2 (val), ToastTriggered (upval), CapturesToastType (upval)
                    a1_2:dispatch((ToastTriggered(CapturesToastType.MomentFailed)))
                end

            if publishMomentWithTags(a1, a2, a3, a4, a5, a6, v1) then
                a1_2:dispatch((ToastTriggered(CapturesToastType.MomentProcessing)))
            end
        end
    end
end

require(Parent_2.MomentsCreationFlow)

local MomentsCreation_2 = require(Parent_2.MomentsCreation)
local MomentsCommon = require(Parent_2.MomentsCommon)

require(Parent_2.MomentsTypes)

local normalizeMomentMetadata = require(Parent.Utils.normalizeMomentMetadata)
local GetFFlagMomentsUseUploadPostAsync = MomentsCommon.Flags.GetFFlagMomentsUseUploadPostAsync
local makePostMetadata = MomentsCreation_2.makePostMetadata

return function(a1, a2, a3, a4)
    -- Line: 61
    -- upvalues: normalizeMomentMetadata (val), GetFFlagMomentsUseUploadPostAsync (val), makePostMetadata (val)
    -- upvalues: CaptureService (val), ToastTriggered (val), CapturesToastType (val)
    -- types: a1: userdata
    return function(a1_2)
        -- Line: 67
        -- upvalues: normalizeMomentMetadata (upval), a2 (val), GetFFlagMomentsUseUploadPostAsync (upval)
        -- upvalues: makePostMetadata (upval), a1 (val), a4 (val), CaptureService (upval), a3 (val)
        -- upvalues: ToastTriggered (upval), CapturesToastType (upval)
        local u3 = normalizeMomentMetadata(a2)

        if not GetFFlagMomentsUseUploadPostAsync() then
            pcall(function() -- Line: 77; upvalues: CaptureService (upval), a1 (upval), u3 (val), a3 (upval)
                CaptureService:UploadCaptureAndPostMoment(a1, u3, a3)
            end)
        else
            local u9 = makePostMetadata(a2, a1)
            pcall(function() -- Line: 72; upvalues: a4 (upval), u9 (val)
                (a4 or game:GetService("MomentsService")):CreatePostAsync(u9)
            end)
        end

        a1_2:dispatch((ToastTriggered(CapturesToastType.MomentProcessing)))
    end
end