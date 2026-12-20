-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.fetchCapturesFromGallery
-- Decompile time: 1.80 ms

local Parent = script.Parent.Parent
local CaptureService = game:GetService("CaptureService")

require(Parent.Types)

local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local FFlagCaptureServiceRetrieveCapturesSafeguard = require(Parent.Flags.FFlagCaptureServiceRetrieveCapturesSafeguard)

return function()
    -- Line: 12
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureService (val)
    -- upvalues: FFlagCaptureServiceRetrieveCapturesSafeguard (val)
    if not FFlagEnableCapturesGalleryRetrievalCoreScript then
        if FFlagCaptureServiceRetrieveCapturesSafeguard then
            local success_2, err_2 = pcall(function() -- Line: 35; upvalues: CaptureService (upval)
                return CaptureService:RetrieveCaptures()
            end)

            if success_2 then
                return err_2
            end

            warn("Failed to retrieve captures from gallery")

            return {}
        end

        return CaptureService:RetrieveCaptures()
    end

    local success, err = pcall(function() -- Line: 14; upvalues: CaptureService (upval)
        local v1, v2 = CaptureService:ReadCapturesFromGalleryAsync()

        if v1 == Enum.ReadCapturesFromGalleryResult.Success then
            return v2
        end

        return nil
    end)

    if success and err then
        local v1 = {}

        for i, v in ipairs((err:GetCurrentPage())) do
            table.insert(v1, v)
        end

        return v1
    end

    warn("Failed to retrieve captures from gallery")

    return {}
end