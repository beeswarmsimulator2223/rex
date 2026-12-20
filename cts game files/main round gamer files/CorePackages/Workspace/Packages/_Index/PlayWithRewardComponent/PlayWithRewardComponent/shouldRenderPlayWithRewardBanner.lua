-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardComponent.PlayWithRewardComponent.shouldRenderPlayWithRewardBanner
-- Decompile time: 0.93 ms

local Players = game:GetService("Players")
local Parent = (script:FindFirstAncestor("PlayWithRewardComponent")).Parent

require(Parent.PlayWithRewardState)

return function(a1, a2, a3, a4) -- Line: 10; upvalues: Players (val); types: a1: string, a2: string, a3: string?
    local LocalPlayer = Players.LocalPlayer
    local v1 = tonumber(a4 and a4.productId or 0) or 0
    local v2 = false

    if LocalPlayer ~= nil then
        v2 = false

        if a2 ~= "" then
            v2 = false

            if a3 ~= nil then
                v2 = false

                if a3 == a1 then
                    v2 = false

                    if a4 ~= nil then
                        v2 = false

                        if a4.adAvailabilityResult == Enum.AdAvailabilityResult.IsAvailable then
                            v2 = false

                            if a4.experimentVariantData ~= nil then
                                if a4.experimentVariantData.titleText ~= "" then
                                    v2 = v1 ~= 0
                                else
                                    v2 = false

                                    if a4.experimentVariantData.subtitleText ~= "" then
                                        v2 = v1 ~= 0
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v2
end