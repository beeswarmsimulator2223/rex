-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getMainGui
-- Decompile time: 1.76 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Wrappers = require(Foundation.Utility.Wrappers)
local CoreGui = Wrappers.Services.CoreGui
local RunService = Wrappers.Services.RunService
local Players = Wrappers.Services.Players
local isPluginSecurity = require(Foundation.Utility.isPluginSecurity)
local u19 = nil

local function getPlayerGui() -- Line: 12; upvalues: RunService (val), Players (val)
    if RunService:IsClient() and Players.LocalPlayer and RunService:IsRunning() then
        return Players.LocalPlayer:WaitForChild("PlayerGui", 3)
    end

    return nil
end

return function()
    -- Line: 20
    -- upvalues: isPluginSecurity (val), CoreGui (val), u19 (ref), RunService (val), Players (val)
    if isPluginSecurity() then
        return CoreGui
    end

    if u19 == nil then
        u19 = if not RunService:IsClient() then
            nil
        else
            if not Players.LocalPlayer then
                nil
            else
                if RunService:IsRunning() then Players.LocalPlayer:WaitForChild("PlayerGui", 3) else nil
    end

    return u19
end