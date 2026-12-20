-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CachedPolicyService.CachedPolicyService.PolicyService
-- Decompile time: 4.10 ms

local Players = game:GetService("Players")
local u5 = true
local u6 = false
local u7 = nil
local u8 = false
local u9 = false
local BindableEvent = Instance.new("BindableEvent")

return {
    InitAsync = function(a1)
        -- Line: 21
        -- upvalues: u5 (ref), u6 (ref), u8 (ref), u9 (ref), BindableEvent (val), Players (val), u7 (ref)
        if _G.__TESTEZ_RUNNING_TEST__ then
            u5 = false
            u6 = true

            return
        end

        if u8 then
            return
        end

        if u9 then
            BindableEvent.Event:Wait()
            return
        end

        u9 = true
        local LocalPlayer = Players.LocalPlayer

        while not LocalPlayer do
            Players.PlayerAdded:Wait()

            LocalPlayer = Players.LocalPlayer
        end

        assert(LocalPlayer, "")

        pcall(function() -- Line: 45; upvalues: u7 (upval), LocalPlayer (ref)
            u7 = (game:GetService("PolicyService")):GetPolicyInfoForPlayerAsync(LocalPlayer)
        end)

        if u7 then
            u5 = u7.IsSubjectToChinaPolicies
            u6 = u7.IsContentSharingAllowed
        end

        u8 = true
        BindableEvent:Fire()
    end,
    IsSubjectToChinaPolicies = function(a1) -- Line: 57; upvalues: u5 (ref)
        a1:InitAsync()
        return u5
    end,
    IsContentSharingAllowed = function(a1) -- Line: 63; upvalues: u6 (ref)
        a1:InitAsync()
        return u6
    end,
}