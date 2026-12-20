-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceVersionHistory
-- Decompile time: 0.56 ms

local PlaceVersionHistoryStoreTypes = require(script.PlaceVersionHistoryStoreTypes)
return {
    createPlaceVersionHistoryStore = require(script.createPlaceVersionHistoryStore),
    getPlaceVersionHistoryStore = require(script.getPlaceVersionHistoryStore),
    PlaceVersionHistoryStoreTypes = PlaceVersionHistoryStoreTypes,
    SaveType = PlaceVersionHistoryStoreTypes.SaveType,
    PublishStatus = PlaceVersionHistoryStoreTypes.PublishStatus,
}