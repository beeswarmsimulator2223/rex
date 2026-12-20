-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.resetPhysicsData
-- Decompile time: 2.72 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent

require(Parent.util.Types)

local Analytics = require(Parent.Analytics)
local getFIntUGCValidationPartMaxMass = require(Parent.flags.getFIntUGCValidationPartMaxMass)

return function(a1, a2)
    -- Line: 14
    -- upvalues: UGCValidationService (val), Analytics (val), getFIntUGCValidationPartMaxMass (val)
    -- types: a1: table
    local Descendants, Mass
    local v1 = tick()

    if not game:GetEngineFeature("EngineResetCollisionFidelity") then
        return false, "EngineResetCollisionFidelity is not enabled"
    end

    local skipPhysicsDataReset = if not a2.bypassFlags then
        false
    else
        a2.bypassFlags.skipPhysicsDataReset
    local v2 = nil
    local v3 = nil
    local v4 = a2

    for i, j in a1, v2, v3 do
        Descendants = j:GetDescendants()
        table.insert(Descendants, 1, j)

        for k, n in Descendants do
            if n:IsA("MeshPart") and not skipPhysicsDataReset then
                if not pcall(function() -- Line: 31; upvalues: UGCValidationService (upval), n (val)
                    UGCValidationService:ResetCollisionFidelity(n, n.CollisionFidelity)
                end) then
                    if v4.isServer then
                        error("Failed to load mesh data")
                    end

                    Analytics.reportFailure(Analytics.ErrorType.resetPhysicsData_FailedToLoadMesh, nil, v4)

                    return false, "Failed to load mesh data"
                end

                Mass = n:GetMass()

                if getFIntUGCValidationPartMaxMass() < Mass then
                    Analytics.reportFailure(Analytics.ErrorType.resetPhysicsData_LargeMass, nil, v4)
                    return false,
                        string.format("%s has a mass of %d while the limit is %d.", n.Name, n:GetMass(), getFIntUGCValidationPartMaxMass())
                end
            end
        end
    end

    Analytics.recordScriptTime(script.Name, v1, v4)

    return true
end