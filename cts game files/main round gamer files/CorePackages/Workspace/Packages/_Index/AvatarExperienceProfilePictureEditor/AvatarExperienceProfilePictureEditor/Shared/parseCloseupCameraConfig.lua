-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Shared.parseCloseupCameraConfig
-- Decompile time: 1.30 ms

local Constants = require(script.Parent.Parent.Constants)
return function(a1) -- Line: 15; upvalues: Constants (val)
    local DefaultDistanceScale = Constants.DefaultDistanceScale
    local DefaultYRotDeg = Constants.DefaultYRotDeg
    local DefaultFieldOfViewDeg = Constants.DefaultFieldOfViewDeg
    local v1 = nil
    local avatarThumbnailCustomizations = a1 and a1.avatarThumbnailCustomizations

    if avatarThumbnailCustomizations then
        local camera, distanceScale

        for i, j in avatarThumbnailCustomizations do
            if j.thumbnailType == Constants.CloseupThumbnailTypeApi then
                if j.emoteAssetId and j.emoteAssetId ~= 0 then
                    v1 = tostring(j.emoteAssetId)
                end

                camera = j.camera

                if not camera then
                    break
                end

                distanceScale = camera.distanceScale

                if typeof(distanceScale) == "number" and distanceScale ~= -1 then
                    DefaultDistanceScale = distanceScale
                end

                if typeof(camera.yRotDeg) == "number" then
                    DefaultYRotDeg = camera.yRotDeg
                end

                if typeof(camera.fieldOfViewDeg) ~= "number" or not (0 < camera.fieldOfViewDeg) then
                    break
                end

                DefaultFieldOfViewDeg = camera.fieldOfViewDeg
                break
            end
        end
    end

    return {
        distanceScale = DefaultDistanceScale,
        yRotDeg = DefaultYRotDeg,
        fieldOfViewDeg = DefaultFieldOfViewDeg,
        emoteAssetId = v1,
    }
end