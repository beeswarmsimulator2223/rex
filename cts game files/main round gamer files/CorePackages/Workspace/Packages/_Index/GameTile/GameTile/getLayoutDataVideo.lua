-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.getLayoutDataVideo
-- Decompile time: 4.27 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent

require(GameTile.GameTileTypes)

local FFlagLuaAppHomeMomentVideoPrecedence = require(Parent.SharedFlags).FFlagLuaAppHomeMomentVideoPrecedence
local FFlagLuaAppDiscoveryMomentVideoTelemetry = require(Parent.SharedFlags).FFlagLuaAppDiscoveryMomentVideoTelemetry

local function isNonEmptyString(a1) -- Line: 17
    local v1 = false

    if type(a1) == "string" then
        v1 = a1 ~= ""
    end

    return v1
end

local function getMomentVideo(a1)
    -- Line: 21
    -- upvalues: FFlagLuaAppDiscoveryMomentVideoTelemetry (val)
    -- types: a1: table
    local momentVideoAssetId = a1.momentVideoAssetId
    local v1 = false

    if type(momentVideoAssetId) == "string" then
        v1 = momentVideoAssetId ~= ""
    end

    if v1 then
        local momentVideoAssetAccessContext = a1.momentVideoAssetAccessContext
        v1 = false

        if type(momentVideoAssetAccessContext) == "string" then
            v1 = momentVideoAssetAccessContext ~= ""
        end

        if v1 then
            return {
                assetId = a1.momentVideoAssetId,
                accessContext = a1.momentVideoAssetAccessContext,
                isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else true,
            }
        end
    end

    return nil
end

return function(a1, a2)
    -- Line: 38
    -- upvalues: FFlagLuaAppHomeMomentVideoPrecedence (val), FFlagLuaAppDiscoveryMomentVideoTelemetry (val)
    -- types: a2: string?
    local v1
    local primaryMediaAsset = a1 and a1.primaryMediaAsset

    if FFlagLuaAppHomeMomentVideoPrecedence then
        local v2

        if not primaryMediaAsset then
            v2 = nil
        else
            local momentVideoAssetId = primaryMediaAsset.momentVideoAssetId
            v1 = false

            if type(momentVideoAssetId) == "string" then
                v1 = momentVideoAssetId ~= ""
            end

            if not v1 then
                v2 = nil
            else
                local momentVideoAssetAccessContext = primaryMediaAsset.momentVideoAssetAccessContext
                v1 = false

                if type(momentVideoAssetAccessContext) == "string" then
                    v1 = momentVideoAssetAccessContext ~= ""
                end

                if not v1 then
                    v2 = nil
                else
                    v2 = {
                        assetId = primaryMediaAsset.momentVideoAssetId,
                        accessContext = primaryMediaAsset.momentVideoAssetAccessContext,
                    }
                    v2.isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else true
                end
            end
        end

        if v2 then
            return v2
        end
    end

    if a2 then
        return {assetId = a2}
    end

    if not primaryMediaAsset then
        return nil
    end

    if primaryMediaAsset.wideVideoAssetId then
        return {assetId = primaryMediaAsset.wideVideoAssetId}
    end

    if FFlagLuaAppHomeMomentVideoPrecedence then
        return nil
    end

    local momentVideoAssetId_2 = primaryMediaAsset.momentVideoAssetId
    v1 = false

    if type(momentVideoAssetId_2) == "string" then
        v1 = momentVideoAssetId_2 ~= ""
    end

    if v1 then
        local momentVideoAssetAccessContext_2 = primaryMediaAsset.momentVideoAssetAccessContext
        v1 = false

        if type(momentVideoAssetAccessContext_2) == "string" then
            v1 = momentVideoAssetAccessContext_2 ~= ""
        end

        if v1 then
            return {
                assetId = primaryMediaAsset.momentVideoAssetId,
                accessContext = primaryMediaAsset.momentVideoAssetAccessContext,
                isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else true,
            }
        end
    end

    return nil
end