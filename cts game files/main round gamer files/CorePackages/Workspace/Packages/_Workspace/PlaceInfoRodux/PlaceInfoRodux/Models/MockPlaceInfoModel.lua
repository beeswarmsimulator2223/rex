-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlaceInfoRodux.PlaceInfoRodux.Models.MockPlaceInfoModel
-- Decompile time: 1.86 ms

local Parent = (script:FindFirstAncestor("PlaceInfoRodux")).Parent
local GenerateStringId = require(Parent.AppCommonLib).GenerateStringId
local PlaceInfoModel = require(script.Parent.PlaceInfoModel)
local v1 = {
    mock = function() -- Line: 11; upvalues: PlaceInfoModel (val), GenerateStringId (val)
        local v1 = PlaceInfoModel.new()
        v1.builder = "builder"
        v1.builderId = GenerateStringId()
        v1.description = "description"
        v1.imageToken = GenerateStringId()
        v1.isPlayable = true
        v1.name = "name"
        v1.placeId = GenerateStringId()
        v1.price = 0
        v1.reasonProhibited = nil
        v1.universeId = GenerateStringId()
        v1.universeRootPlaceId = GenerateStringId()
        v1.url = "url"

        return v1
    end,
}
local v2 = {__index = PlaceInfoModel}

setmetatable(v1, v2)

return v1