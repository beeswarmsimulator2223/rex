-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.preloadAssets
-- Decompile time: 1.79 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local Flags = require(Foundation.Utility.Flags)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local devAssert = require(Foundation.Utility.devAssert)
local Assets = FoundationCloudAssets.Assets
local preloadAsset = FoundationCloudAssets.preloadAsset

return function(a1) -- Line: 11; upvalues: Dash (val), Flags (val), devAssert (val), Assets (val), preloadAsset (val)
    if typeof(a1) == "string" then
        a1 = {a1}
    end

    Dash.forEach(
        a1,
        function(a1) -- Line: 14; upvalues: Flags (upval), devAssert (upval), Assets (upval), preloadAsset (upval)
            local v1 = ("preloadAssets should only be used with valid FoundationCloudAssets; %* is an invalid name"):format(a1)

            if not Flags.FoundationDevOnlyPropAsserts then
                assert(Assets[a1], v1)
                preloadAsset(a1)

                return
            end

            devAssert(Assets[a1], v1)

            if not Assets[a1] then
                return
            end

            preloadAsset(a1)
        end
    )
end