-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.GameTileExperimentation
-- Decompile time: 1.88 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("LuaAppGameTileMigrationExpLayer", "PlayerApp.HomePage.UX.TileLayer")
local FFlagLuaAppUnifyPlayButtonTileIxp = require(Parent.SharedFlags).FFlagLuaAppUnifyPlayButtonTileIxp

local function getIsUserInTreatmentAndSendExposureLog(a1)
    -- Line: 9
    -- upvalues: u15 (val), ExperimentCacheManager (val)
    -- types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u15, true)

    if v1 and v1[a1] ~= nil then
        ExperimentCacheManager.default:sendCustomExposureLog(u15)
        return v1[a1]
    end

    return false
end

local v1 = if not FFlagLuaAppUnifyPlayButtonTileIxp then
    nil
else
    function() -- Line: 26; upvalues: u15 (val), ExperimentCacheManager (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15, true)

        if v1 and v1.IsPlayButtonMigrationEnabled ~= nil then
            ExperimentCacheManager.default:sendCustomExposureLog(u15)
            return v1.IsPlayButtonMigrationEnabled
        end

        return false
    end

return {
    getIsTileMigrationEnabled = function() -- Line: 21; upvalues: u15 (val), ExperimentCacheManager (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15, true)

        if v1 and v1.IsTileMigrationEnabled ~= nil then
            ExperimentCacheManager.default:sendCustomExposureLog(u15)
            return v1.IsTileMigrationEnabled
        end

        return false
    end,
    getIsPlayButtonMigrationEnabled = if not FFlagLuaAppUnifyPlayButtonTileIxp then nil else v1,
}