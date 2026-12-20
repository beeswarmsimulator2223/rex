-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceVersionHistory.PlaceVersionHistoryStoreTypes
-- Decompile time: 0.62 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(DataHydration.DataHydrationTypes)
require(Parent.Signals)

return {
    SaveType = {Null = 0, AutoSave = 1, ManualSave = 2},
    PublishStatus = {NotPublished = 0, Live = 1, PreviouslyPublished = 2},
}