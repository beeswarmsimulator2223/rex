-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.isGenericChallengeResponse
-- Decompile time: 5.28 ms

local Parent_2 = script.Parent.Parent
local GetFFlagEnablePerformPurchaseGCSHandling = require(Parent_2.Flags.GetFFlagEnablePerformPurchaseGCSHandling)

function isGenericChallengeResponse(a1) -- Line: 5; upvalues: GetFFlagEnablePerformPurchaseGCSHandling (val)
    if type(a1) ~= "string" then
        return false
    end

    local v1 = GetFFlagEnablePerformPurchaseGCSHandling()

    if v1 then
        v1 = false

        if a1:match("rblx%-challenge%-response") ~= nil then
            v1 = false

            if a1:match("rblx%-challenge%-id") ~= nil then
                v1 = false

                if a1:match("rblx%-challenge%-metadata") ~= nil then
                    v1 = a1:match("rblx%-challenge%-type") ~= nil
                end
            end
        end
    end

    return v1
end

return isGenericChallengeResponse