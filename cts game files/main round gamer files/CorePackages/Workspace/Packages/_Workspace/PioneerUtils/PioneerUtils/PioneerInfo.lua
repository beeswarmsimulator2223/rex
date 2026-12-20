-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PioneerUtils.PioneerUtils.PioneerInfo
-- Decompile time: 1.97 ms

local Parent = (script:FindFirstAncestor("PioneerUtils")).Parent
local GetFStringPioneerLaunchPlaceId = require(Parent.SharedFlags).GetFStringPioneerLaunchPlaceId
local EngineFeature = game:GetEngineFeature("PioneerDataModelApi")
local u15 = {}

function u15.isPioneerApp() -- Line: 12; upvalues: EngineFeature (val)
    if not EngineFeature then
        return false
    end

    return game:IsPioneerApp() == true
end

function u15.getPioneerSource() -- Line: 20; upvalues: EngineFeature (val)
    if not EngineFeature then
        return nil
    end

    return game:GetPioneerSource()
end

function u15.isDaveyBazooka() -- Line: 28; upvalues: u15 (val)
    local success, err = pcall(function() -- Line: 29; upvalues: u15 (upval)
        return u15.getPioneerSource() == Enum.PioneerSource.DaveyBazooka
    end)
    return success and err
end

function u15.getPioneerRootPlaceId() -- Line: 35; upvalues: GetFStringPioneerLaunchPlaceId (val), EngineFeature (val)
    local v1 = GetFStringPioneerLaunchPlaceId()

    if v1 then
        return v1
    end

    if not EngineFeature then
        return nil
    end

    local PioneerRootPlaceId = game:GetPioneerRootPlaceId()

    if type(PioneerRootPlaceId) == "number" and not (PioneerRootPlaceId <= 0) then
        return PioneerRootPlaceId
    end

    return nil
end

return u15