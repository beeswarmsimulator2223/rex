-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.useShowFlashOverlay
-- Decompile time: 2.60 ms

local AppStorageService = game:GetService("AppStorageService")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local RoactUtils = require(Parent_2.RoactUtils)
local Constants = require(Parent.Constants)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local function u18() -- Line: 19; upvalues: AppStorageService (val), Constants (val)
    pcall(function() -- Line: 20; upvalues: AppStorageService (upval), Constants (upval)
        AppStorageService:SetItem(Constants.LastFlashOccurrenceTsLocalStorageKey, (tostring((DateTime.now()).UnixTimestampMillis)))
        AppStorageService:Flush()
    end)
end

return function(a1) -- Line: 29; upvalues: AppStorageService (val), useSelector (val), Constants (val), u18 (val)
    local u2 = if not a1 then AppStorageService else a1

    if not useSelector(function(a1) -- Line: 32; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsOverlayFlashActive
    end) then
        return false, u18
    end

    local success, err = pcall(function() -- Line: 40; upvalues: u2 (val), Constants (upval)
        return u2:GetItem(Constants.LastFlashOccurrenceTsLocalStorageKey)
    end)

    if not success then
        return false, u18
    end

    local v1 = tonumber(err)

    if v1 == nil then
        return false, u18
    end

    assert(v1 ~= nil, "lastFlashOccurrenceTs cannot be nil")

    if DateTime.now().UnixTimestampMillis - v1 < 500 then
        return false, u18
    end

    return true, u18
end