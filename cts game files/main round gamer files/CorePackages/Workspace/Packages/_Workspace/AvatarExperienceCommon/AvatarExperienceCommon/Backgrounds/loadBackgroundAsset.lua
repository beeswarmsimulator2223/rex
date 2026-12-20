-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Backgrounds.loadBackgroundAsset
-- Decompile time: 0.84 ms

local assetSource = require(script.Parent.assetSource)
require(script.Parent.types)

local default = assetSource.default
local u11 = {}

return {
    load = function(a1) -- Line: 14; upvalues: u11 (ref), default (val); types: a1: number
        local v1 = u11[a1]

        if v1 then
            return v1
        end

        local v2 = (default(a1)):catch(function(a1_2) -- Line: 20; upvalues: u11 (upval), a1 (val)
            u11[a1] = nil
            error(a1_2)
        end)
        u11[a1] = v2

        return v2
    end,
    clearCache = function() -- Line: 28; upvalues: u11 (ref)
        u11 = {}
    end,
}