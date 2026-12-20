-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Utils.isCompactUpsellBanner
-- Decompile time: 1.49 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
require(SocialUpsell.Types)

return function(a1) -- Line: 7
    local v1

    if a1.buttons then
        v1 = false

        if #a1.buttons < 2 then
            if not a1.labelItems then
                v1 = not a1.image and not a1.body and not a1.isDismissable
            else
                v1 = false

                if #a1.labelItems == 0 then
                    v1 = not a1.image and not a1.body and not a1.isDismissable
                end
            end
        end
    elseif not a1.labelItems then
        v1 = not a1.image and not a1.body and not a1.isDismissable
    else
        v1 = false

        if #a1.labelItems == 0 then
            v1 = not a1.image and not a1.body and not a1.isDismissable
        end
    end

    return v1
end