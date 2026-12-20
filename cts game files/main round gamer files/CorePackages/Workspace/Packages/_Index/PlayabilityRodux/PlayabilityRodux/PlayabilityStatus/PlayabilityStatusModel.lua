-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayabilityRodux.PlayabilityRodux.PlayabilityStatus.PlayabilityStatusModel
-- Decompile time: 2.90 ms

local Parent = script:FindFirstAncestor("PlayabilityRodux").Parent
local PlayabilityStatusEnum = (require(Parent.DiscoveryTypes)).PlayabilityStatusEnum
local FFlagLuaAppPlayableUxTreatment = require(Parent.SharedFlags).FFlagLuaAppPlayableUxTreatment
local FFlagLuaAppPlayButtonPrivatePT = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePT
local Result = require(Parent.Result)
local u21 = {}

function u21.new() -- Line: 58
    return {}
end

function u21.mock() -- Line: 64; upvalues: u21 (val), PlayabilityStatusEnum (val)
    local v1 = u21.new()
    v1.universeId = "149757"
    v1.isPlayable = true
    v1.playabilityStatus = PlayabilityStatusEnum.Playable

    return v1
end

function u21.fromJsonData(a1)
    -- Line: 73
    -- upvalues: Result (val), u21 (val), FFlagLuaAppPlayButtonPrivatePT (val), FFlagLuaAppPlayableUxTreatment (val)
    if type(a1.universeId) ~= "number" and type(a1.universeId) ~= "string" then
        return Result.error("PlayabilityStatus.fromJsonData expects universeId to be a number or a string")
    end

    if type(a1.isPlayable) ~= "boolean" then
        return Result.error("PlayabilityStatus.fromJsonData expects isPlayable to be a boolean")
    end

    if type(a1.playabilityStatus) ~= "string" then
        return Result.error("PlayabilityStatus.fromJsonData expects playabilityStatus to be a string")
    end

    local v1 = u21.new()
    v1.universeId = tostring(a1.universeId)
    v1.isPlayable = a1.isPlayable
    v1.playabilityStatus = a1.playabilityStatus
    v1.unplayableDisplayText = a1.unplayableDisplayText

    if type(a1.demoModeAvailable) == "boolean" then
        v1.demoModeAvailable = a1.demoModeAvailable
    end

    if FFlagLuaAppPlayButtonPrivatePT then
        local privatePlaytestInfo = a1.privatePlaytestInfo

        if type(privatePlaytestInfo) == "table"
            and type(privatePlaytestInfo.isPlayable) == "boolean" then
            v1.privatePlaytestInfo = {
                isPlayable = privatePlaytestInfo.isPlayable,
                playabilityStatus = privatePlaytestInfo.playabilityStatus,
            }
        end
    end

    if FFlagLuaAppPlayableUxTreatment then
        local playableUxTreatment = a1.playableUxTreatment

        if playableUxTreatment
            and type(playableUxTreatment) == "table"
            and type(playableUxTreatment.treatment) == "string" then
            v1.playableUxTreatment = {treatment = playableUxTreatment.treatment, data = playableUxTreatment.data}
        end
    end

    return Result.success(v1)
end

return u21