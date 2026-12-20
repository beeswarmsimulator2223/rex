-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Thunks.FetchPlaceInfo
-- Decompile time: 1.50 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GetGameNameAndDescription = require(CorePackages.Workspace.Packages.GameDetailRodux).GetGameNameAndDescription
local u32 = require(RobloxGui.Modules.Common.httpRequest)(HttpRbxApiService)
local Parent_2 = script.Parent.Parent
local SetPlaceInfo = require(Parent_2.Actions.SetPlaceInfo)

return function(a1) -- Line: 16; upvalues: GetGameNameAndDescription (val), u32 (val), SetPlaceInfo (val)
    return function(a1_2)
        -- Line: 17
        -- upvalues: a1 (val), GetGameNameAndDescription (upval), u32 (upval), SetPlaceInfo (upval)
        if a1 == 0 then
            return
        end

        ;((GetGameNameAndDescription(u32, a1)):andThen(function(a1)
            -- Line: 21
            -- upvalues: a1_2 (val), SetPlaceInfo (upval)
            a1_2:dispatch((SetPlaceInfo(a1.Name, a1.Description)))
        end)):catch(function() -- Line: 23
            warn("Unable to fetch place info for TrustAndSafety.")
        end)
    end
end