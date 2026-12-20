-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.parseGamePassTrialAvailabilities
-- Decompile time: 2.00 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
require(InExperienceShop.Types)

local function parseRedeemedEndTime(a1) -- Line: 7
    if typeof(a1) ~= "string" then
        return nil
    end

    return DateTime.fromIsoDate(a1)
end

local function clearPass(a1, a2) -- Line: 15; types: a2: string
    a1.available[a2] = nil
    a1.active[a2] = nil
    a1.redeemed[a2] = nil
end

return function(a1) -- Line: 24; types: a1: table
    local endTime, redeemed, status, v1, v2
    local v3 = {available = {}, active = {}, redeemed = {}}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if typeof(j) == "table" and j.gamePassId ~= nil then
            v2 = tostring(j.gamePassId)
            status = j.status

            if status == "Available" or status == "Active" or status == "Redeemed" then
                v3.available[v2] = nil
                v3.active[v2] = nil
                v3.redeemed[v2] = nil

                if status == "Available" then
                    v3.available[v2] = true
                elseif status ~= "Active" then
                    redeemed = v3.redeemed
                    v1 = {gamePassId = v2}
                    endTime = j.endTime
                    v1.endTime = if typeof(endTime) == "string" then
                        DateTime.fromIsoDate(endTime)
                    else
                        nil
                    redeemed[v2] = v1
                else
                    v3.active[v2] = true
                end
            end
        end
    end

    return v3
end