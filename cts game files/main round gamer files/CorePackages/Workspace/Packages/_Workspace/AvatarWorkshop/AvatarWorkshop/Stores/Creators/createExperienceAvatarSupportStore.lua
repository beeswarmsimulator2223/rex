-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore
-- Decompile time: 6.94 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local Url = (require(Parent.Http)).Url
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local ExperienceAvatarSupportType = require(AvatarWorkshop.Enums.ExperienceAvatarSupportType)
local createSignal = Signals.createSignal
local DataStatus = DataHydration.DataStatus
local u38 = Url.AVATAR_URL .. "v2/avatar/experience/get-experience-avatar-support"
local u39 = {
    [0] = ExperienceAvatarSupportType.NoSupport,
    [2] = ExperienceAvatarSupportType.FullSupport,
}
local u43 = {Enum.HumanoidRigType.R6, [3] = Enum.HumanoidRigType.R15}
local u46 = {supportType = ExperienceAvatarSupportType.UnknownSupport}

local function readUnobservedAssetTypes(a1) -- Line: 62; upvalues: AvatarAssetTypeMappings (val)
    local itemTypeId, v1

    if type(a1) ~= "table" then
        return nil
    end

    local v2 = {}

    for i, j in a1 do
        if type(j) == "table" then
            itemTypeId = j.itemTypeId

            if j.itemType == "Asset" and type(itemTypeId) == "number" then
                v1 = AvatarAssetTypeMappings.assetTypeFromId[itemTypeId]

                if v1 then
                    table.insert(v2, v1)
                end
            end
        end
    end

    return v2
end

local function readBoolean(a1) -- Line: 83
    if type(a1) == "boolean" then
        return a1
    end

    return nil
end

local function defaultGetAsyncFullUrl(a1) -- Line: 87; upvalues: HttpRbxApiService (val); types: a1: string
    return HttpRbxApiService:GetAsyncFullUrl(a1)
end

return function(a1)
    -- Line: 91
    -- upvalues: defaultGetAsyncFullUrl (val), createSignal (val), DataStatus (val), HttpService (val), u38 (val)
    -- upvalues: u39 (val), ExperienceAvatarSupportType (val), u43 (val), readUnobservedAssetTypes (val), u46 (val)
    -- types: a1: function?
    local u2 = a1

    if not u2 then
        u2 = defaultGetAsyncFullUrl
    end

    local v1, u6 = createSignal(nil)
    local v2, u11 = createSignal(DataStatus.NotReady)
    local u12 = {data = v1, status = v2}
    local u13 = false

    return {
        getSupport = function() -- Line: 133; upvalues: u12 (val)
            return u12
        end,
        fetch = function()
            -- Line: 102
            -- upvalues: u13 (ref), HttpService (upval), u2 (val), u38 (upval), u6 (val), u39 (upval)
            -- upvalues: ExperienceAvatarSupportType (upval), u43 (upval), readUnobservedAssetTypes (upval), u11 (val)
            -- upvalues: DataStatus (upval), u46 (upval)
            if u13 then
                return
            end

            u13 = true
            task.spawn(function()
                -- Line: 108
                -- upvalues: HttpService (upval), u2 (upval), u38 (upval), u6 (upval), u39 (upval)
                -- upvalues: ExperienceAvatarSupportType (upval), u43 (upval), readUnobservedAssetTypes (upval)
                -- upvalues: u11 (upval), DataStatus (upval), u46 (upval)
                local success, err = pcall(function()
                    -- Line: 109
                    -- upvalues: HttpService (upval), u2 (upval), u38 (upval)
                    return HttpService:JSONDecode((u2(u38)))
                end)

                if success and type(err) == "table" then
                    local v1 = u6
                    local v2 = {}
                    local UnknownSupport = u39[err.experienceAvatarSupportType]
                        or ExperienceAvatarSupportType.UnknownSupport
                    v2.supportType = UnknownSupport
                    v2.forcedRigType = u43[err.experienceAvatarType]
                    v2.unobservedAssetTypes = readUnobservedAssetTypes(err.unobservedItemTypes)
                    local isLayeredClothingObserved = err.isLayeredClothingObserved
                    v2.isLayeredClothingObserved = if type(isLayeredClothingObserved) ~= "boolean" then
                        nil
                    else
                        isLayeredClothingObserved
                    local isFacialAnimationObserved = err.isFacialAnimationObserved
                    v2.isFacialAnimationObserved = if type(isFacialAnimationObserved) ~= "boolean" then
                        nil
                    else
                        isFacialAnimationObserved

                    v1(v2)
                    u11(DataStatus.Ready)

                    return
                end

                warn("AvatarWorkshop: couldn't load the experience's avatar support:", err)
                u6(u46)
                u11(DataStatus.Failed)
            end)
        end,
    }
end