-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getAttachmentCFrameInPartSpace
-- Decompile time: 0.86 ms

local Parent_2 = script.Parent.Parent
local R15plusUtils = require(Parent_2.util.R15plusUtils)

return function(a1) -- Line: 12; upvalues: R15plusUtils (val); types: a1: userdata
    if not R15plusUtils.checkFlagEnabledForAllowHrd() then
        return a1.CFrame
    end

    local CFrame = a1.CFrame
    local Parent = a1.Parent

    while Parent do
        if not Parent:IsA("Attachment") then
            break
        end

        CFrame = Parent.CFrame * CFrame
        Parent = Parent.Parent
    end

    return CFrame
end