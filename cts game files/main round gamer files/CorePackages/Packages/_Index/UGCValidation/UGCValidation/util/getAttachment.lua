-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getAttachment
-- Decompile time: 0.49 ms

return function(a1, a2) -- Line: 1; types: a1: userdata, a2: table
    local v1

    for k, v in pairs(a2) do
        v1 = a1:FindFirstChild(v)

        if v1 then
            if v1:IsA("Attachment") then
                return v1
            end

            return v1
        end
    end

    return nil
end