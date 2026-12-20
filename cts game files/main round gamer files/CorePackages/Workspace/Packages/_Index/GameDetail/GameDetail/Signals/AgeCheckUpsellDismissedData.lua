-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.Signals.AgeCheckUpsellDismissedData
-- Decompile time: 1.84 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("GameDetail").Parent
local Signals = require(Parent.Signals)
local FFlagLuaAppDismissUnlockUpsell = (require(Parent.SharedFlags)).FFlagLuaAppDismissUnlockUpsell
local u20, u21 = Signals.createSignal(false)

local function getIsAgeCheckUpsellDismissed(a1) -- Line: 15; upvalues: u20 (val)
    return u20(a1)
end

local function setAgeCheckUpsellDismissed() -- Line: 19; upvalues: u21 (val)
    u21(true)
end

local function getLocalPlayerUserId() -- Line: 23; upvalues: Players (val)
    local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil

    if UserId ~= nil and not (UserId <= 0) then
        return UserId
    end

    return nil
end

if FFlagLuaAppDismissUnlockUpsell then
    local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil
    local u31 = if UserId == nil then nil else if not (UserId <= 0) then UserId else nil

    ;(Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
        -- Line: 35
        -- upvalues: Players (val), u31 (ref), u21 (val)
        local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil
        local v1 = if UserId == nil then nil else if not (UserId <= 0) then UserId else nil

        if v1 ~= u31 then
            u31 = v1
            u21(false)
        end
    end)
end

return {
    getIsAgeCheckUpsellDismissed = getIsAgeCheckUpsellDismissed,
    setAgeCheckUpsellDismissed = setAgeCheckUpsellDismissed,
}