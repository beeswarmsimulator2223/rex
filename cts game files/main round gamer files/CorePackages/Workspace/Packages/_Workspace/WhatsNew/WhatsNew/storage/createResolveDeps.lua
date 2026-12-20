-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.storage.createResolveDeps
-- Decompile time: 2.03 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Constants = require(WhatsNew.Constants)
local EntryStorage = require(script.Parent.EntryStorage)

require(WhatsNew.Types)

local Players = game:GetService("Players")

local function getAccountAgeDays() -- Line: 18; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer == nil then
        return (1 / 0)
    end

    return LocalPlayer.AccountAge
end

return {
    createResolveDeps = function(a1) -- Line: 26; upvalues: Players (val), EntryStorage (val), Constants (val); types: a1: table?
        local v1 = a1 or {}
        local accountAgeDays = v1.accountAgeDays

        if not accountAgeDays then
            local LocalPlayer = Players.LocalPlayer
            accountAgeDays = if LocalPlayer ~= nil then LocalPlayer.AccountAge else (1 / 0)
        end

        local v2 = {
            storage = EntryStorage.getEntries(),
            onboardingEligible = accountAgeDays < Constants.OnboardingAccountAge,
        }
        local currentTime = v1.currentTime or DateTime.now().UnixTimestamp
        v2.currentTime = currentTime

        return v2
    end,
}