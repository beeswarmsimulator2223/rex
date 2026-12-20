-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.GetHasGuiHidingPermission
-- Decompile time: 1.23 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Promise = require(CorePackages.Packages.Promise)
local RobloxGui = CoreGui.RobloxGui
local GetFIntCanHideGuiGroupId = require(RobloxGui.Modules.Flags.GetFIntCanHideGuiGroupId)

return function(a1, a2, a3) -- Line: 11; upvalues: Promise (val), GetFIntCanHideGuiGroupId (val)
    return Promise.new(function(a1, a2_2) -- Line: 12; upvalues: a2 (val), GetFIntCanHideGuiGroupId (upval)
        if not game:GetEngineFeature("GuiHidingApiSupport") then
            a1(false)
            return
        end

        if not a2 then
            a2_2("Invalid local player")
            return
        end

        local u14 = false
        local success, err = pcall(function()
            -- Line: 24
            -- upvalues: GetFIntCanHideGuiGroupId (upval), u14 (ref), a2 (upval)
            local v1 = GetFIntCanHideGuiGroupId()
            u14 = a2:IsInGroupAsync(v1)
        end)

        if not success then
            a2_2(err)
        else
            a1(u14)
        end
    end)
end