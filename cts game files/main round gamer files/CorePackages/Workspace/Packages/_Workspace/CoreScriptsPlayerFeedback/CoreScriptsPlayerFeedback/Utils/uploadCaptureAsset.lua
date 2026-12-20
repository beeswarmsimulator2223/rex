-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Utils.uploadCaptureAsset
-- Decompile time: 2.22 ms

local EngineFeature = game:GetEngineFeature("EnableCaptureUploadForSupportTicket")
local EngineFeature_2 = game:GetEngineFeature("EnableCheckUploadCaptureStatusForSupportTicket")

return function(a1, a2) -- Line: 15; upvalues: EngineFeature (val), EngineFeature_2 (val); types: a2: table?
    if EngineFeature and EngineFeature_2 then
        local CaptureService = a2

        if not CaptureService then
            CaptureService = game:GetService("CaptureService")
        end

        local success, err, u16 = pcall(function() -- Line: 25; upvalues: CaptureService (val), a1 (val)
            return CaptureService:StartUploadCaptureForSupportTicketAsync(a1)
        end)

        if success and err == Enum.UploadCaptureResult.Success then
            local err_2, success_2, v1

            for i = 1, 120 do
                task.wait(5)

                success_2, err_2, v1 = pcall(function() -- Line: 38; upvalues: CaptureService (val), u16 (val)
                    return CaptureService:CheckUploadCaptureStatusForSupportTicketAsync(u16)
                end)

                if not success_2 then
                    return nil, Enum.UploadCaptureResult.UploadFailed
                end

                if err_2 == Enum.UploadCaptureResult.Success then
                    return v1, nil
                end

                if err_2 ~= Enum.UploadCaptureResult.UploadPending then
                    return nil, err_2
                end
            end

            return nil, Enum.UploadCaptureResult.UploadFailed
        end

        return nil,
            if not success then
                Enum.UploadCaptureResult.UploadFailed
            else
                if err == nil then Enum.UploadCaptureResult.UploadFailed else err
    end

    return nil, Enum.UploadCaptureResult.UploadFailed
end