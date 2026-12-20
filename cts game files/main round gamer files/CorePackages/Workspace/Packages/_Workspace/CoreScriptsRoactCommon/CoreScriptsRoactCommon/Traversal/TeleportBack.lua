-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Traversal.TeleportBack
-- Decompile time: 2.48 ms

local TeleportService = game:GetService("TeleportService")
local EngineFeature = game:GetEngineFeature("UseTeleportedPlacesBackHistory2")
local Parent = (script:FindFirstAncestor("CoreScriptsRoactCommon")).Parent
local isRunningInStudio = (require(Parent.AppCommonLib)).isRunningInStudio
local FFlagUseLocalTraversalHistory = (require(script.Parent.Flags)).FFlagUseLocalTraversalHistory
local u31 = game:DefineFastInt("TeleportBackAttemptLimit", 5)
local u37 = game:DefineFastInt("TeleportBackRetryDelay", 1)

return function(a1)
    -- Line: 17
    -- upvalues: isRunningInStudio (val), FFlagUseLocalTraversalHistory (val), EngineFeature (val)
    -- upvalues: TeleportService (val), u37 (val), u31 (val)
    -- types: a1: number?
    local err, success, v1, v2

    if isRunningInStudio() then
        warn("Teleporting is not supported in Studio")
        return
    end

    local v3 = 0

    repeat
        success, err = pcall(function()
            -- Line: 27
            -- upvalues: FFlagUseLocalTraversalHistory (upval), EngineFeature (upval), a1 (val), TeleportService (upval)
            if not FFlagUseLocalTraversalHistory and not EngineFeature then
                return TeleportService:TeleportTrustedBackForth(false)
            end

            if a1 then
                return TeleportService:TeleportTrustedBackHistory(a1)
            end

            return TeleportService:TeleportTrustedBackForth(false)
        end)
        v2 = err
        v3 = v3 + 1

        if not success then
            task.wait(u37)
        end
    until v1 or v3 == u31

    if not v1 then
        warn(v2)
    end

    return v1, v2
end