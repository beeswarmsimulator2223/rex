-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Capture.isDmrReady
-- Decompile time: 1.53 ms

return function(a1) -- Line: 15
    if a1 == nil then
        return false
    end

    local success, err = pcall(function() -- Line: 21; upvalues: a1 (val)
        return a1.CaptureType
    end)

    if success and err == Enum.CaptureType.Video then
        local success_2, err_2 = pcall(function() -- Line: 27; upvalues: a1 (val)
            return a1:GetDmrInfo()
        end)
        local v1 = success_2

        if v1 then
            v1 = false

            if typeof(err_2) == "table" then
                v1 = err_2.Status == "Ready"
            end
        end

        return v1
    end

    return false
end