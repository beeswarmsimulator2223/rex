-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.Signals.AgeCheckUpsellRenderedData
-- Decompile time: 1.84 ms

local Parent = (script:FindFirstAncestor("GameDetail")).Parent
local Signals = require(Parent.Signals)
local AgeCheckUpsellDismissedData = require(script.Parent.AgeCheckUpsellDismissedData)
local u14 = {}

local function getOrCreate(a1) -- Line: 15; upvalues: u14 (val), Signals (val); types: a1: string
    local v1 = u14[a1]

    if not v1 then
        local v2, v3 = Signals.createSignal(false)
        u14[a1] = {get = v2, set = v3}
    end

    return v1
end

return {
    getIsAgeCheckUpsellRendered = function(a1, a2)
        -- Line: 32
        -- upvalues: AgeCheckUpsellDismissedData (val), u14 (val), Signals (val)
        -- types: a2: string?
        if a2 ~= nil and a2 ~= "" then
            if AgeCheckUpsellDismissedData.getIsAgeCheckUpsellDismissed(a1) then
                return false
            end

            local v1 = u14[a2]

            if not v1 then
                local v2, v3 = Signals.createSignal(false)
                u14[a2] = {get = v2, set = v3}
            end

            return v1.get(a1)
        end

        return false
    end,
    setAgeCheckUpsellRendered = function(a1, a2) -- Line: 25; upvalues: u14 (val), Signals (val); types: a1: string, a2: boolean
        if a1 ~= nil and a1 ~= "" then
            local v1 = u14[a1]

            if not v1 then
                local v2, v3 = Signals.createSignal(false)
                u14[a1] = {get = v2, set = v3}
            end

            v1.set(a2)
        end
    end,
}