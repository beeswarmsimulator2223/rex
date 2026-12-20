-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Stores.createAvatarSwitcherStore
-- Decompile time: 26.59 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local Url = require(Parent.Http).Url
local Cryo = require(Parent.Cryo)
local InventoryItemAvailability = require(Parent.AvatarExperienceSlotBasedEditor).Enums.InventoryItemAvailability
local sendAXCounterV2 = (require(Parent.AvatarExperienceAnalytics)).sendAXCounterV2
local applyOutfit = require(AvatarSwitcher.Utils.applyOutfit)
local ExperienceAvatarSupportType = require(AvatarSwitcher.Enums.ExperienceAvatarSupportType)
local Constants = require(AvatarSwitcher.Constants)
local FFlagAvatarSwitcherUseAvatarInventoryEndpoint = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherUseAvatarInventoryEndpoint
local FFlagAvatarSwitcherAccurateAvatarWarning = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherAccurateAvatarWarning
local FFlagAvatarSwitcherCounters = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherCounters
local FFlagAvatarSwitcherExpiredItemsWarning = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherExpiredItemsWarning
local FFlagAXInventoryIncludeUnavailableItems = require(Parent.AvatarExperienceFlags).FFlagAXInventoryIncludeUnavailableItems
local u83 = game:DefineFastFlag("AvatarSwitcherPcallApplyOutfit", false)

require(AvatarSwitcher.types)

local u89 = Url.AVATAR_URL .. "v1/avatar-inventory?"
local u92 = Url.AVATAR_URL .. "v2/avatar/experience/get-experience-avatar-support"

return function()
    -- Line: 42
    -- upvalues: createSignal (val), createComputed (val), AvatarEditorService (val)
    -- upvalues: FFlagAvatarSwitcherAccurateAvatarWarning (val), Cryo (val)
    -- upvalues: FFlagAvatarSwitcherUseAvatarInventoryEndpoint (val), FFlagAXInventoryIncludeUnavailableItems (val)
    -- upvalues: u89 (val), Url (val), HttpRbxApiService (val), HttpService (val), FFlagAvatarSwitcherCounters (val)
    -- upvalues: sendAXCounterV2 (val), Constants (val), InventoryItemAvailability (val)
    -- upvalues: FFlagAvatarSwitcherExpiredItemsWarning (val), u83 (val), applyOutfit (val), u92 (val)
    -- upvalues: ExperienceAvatarSupportType (val), Players (val)
    local u2, u3 = createSignal({})
    local u6, u7 = createSignal({})
    local u10, u11 = createSignal(false)
    local u14, u15 = createSignal(nil)
    local v1, u19 = createSignal(false)
    local v2, u23 = createSignal(false)
    local v3, u27 = createSignal(nil)
    local u30, u31 = createSignal(nil)
    local v4, u35 = createSignal(nil)
    local v5 = createComputed(function(a1) -- Line: 54; upvalues: u10 (val), u2 (val)
        return u10(a1) and #u2(a1) == 0
    end)
    local u41 = createComputed(function(a1) -- Line: 58; upvalues: u14 (val), u6 (val)
        local v1 = u14(a1)

        if v1 == nil then
            return nil
        end

        return u6(a1)[v1]
    end)

    local function fetchOutfitDetails(a1)
        -- Line: 71
        -- upvalues: AvatarEditorService (upval), FFlagAvatarSwitcherAccurateAvatarWarning (upval), u7 (val)
        -- upvalues: Cryo (upval)
        -- types: a1: number
        local success, err = pcall(function() -- Line: 72; upvalues: AvatarEditorService (upval), a1 (val)
            return AvatarEditorService:GetOutfitDetailsAsync(a1)
        end)

        if not success then
            warn(("Avatar Switcher: failed to fetch outfit details for outfitId %*."):format(a1), err)
            return
        end

        if FFlagAvatarSwitcherAccurateAvatarWarning and err.Assets then
            for i, j in err.Assets do
                table.insert(
                    {},
                    j.Id
                )
            end
        end

        local u24 = {id = err.Id, name = err.Name}
        u24.rigType = if err.PlayerAvatarType ~= "R6" then
            Enum.HumanoidRigType.R15
        else
            Enum.HumanoidRigType.R6
        u24.assetIds = if not FFlagAvatarSwitcherAccurateAvatarWarning then nil else nil

        u7(function(a1_2) -- Line: 92; upvalues: Cryo (upval), a1 (val), u24 (val)
            return Cryo.Dictionary.join(
                a1_2,
                {[a1] = u24}
            )
        end)
    end

    local u45 = nil
    local u46 = false
    local u48 = nil

    if Players.LocalPlayer then
        Players.LocalPlayer.CharacterAdded:Connect(function() -- Line: 332; upvalues: u35 (val)
            u35(nil)
        end)
    end

    return {
        getOutfits = u2,
        getLastPageReached = u10,
        getSelectedOutfitId = u14,
        getSelectedOutfitDetails = u41,
        getRespawnPromptShown = v1,
        getIsSwitching = v2,
        getIsEmpty = v5,
        getExperienceAvatarSupportType = v3,
        getExperienceAvatarType = u30,
        getPendingAvatarName = v4,
        toggleRespawnPrompt = function(a1) -- Line: 67; upvalues: u19 (val); types: a1: boolean
            u19(a1)
        end,
        selectOutfit = function(a1)
            -- Line: 101
            -- upvalues: u15 (val), FFlagAvatarSwitcherUseAvatarInventoryEndpoint (upval), u41 (val)
            -- upvalues: fetchOutfitDetails (val)
            -- types: a1: number?
            u15(a1)

            if not FFlagAvatarSwitcherUseAvatarInventoryEndpoint and a1 ~= nil and u41(false) == nil then
                fetchOutfitDetails(a1)
            end
        end,
        fetchNextOutfitsPage = if not FFlagAvatarSwitcherUseAvatarInventoryEndpoint then
            function()
                -- Line: 118
                -- upvalues: u46 (ref), u10 (val), u45 (ref), u11 (val), AvatarEditorService (upval), u3 (val)
                if not u46 and not u10(false) then
                    local CurrentPage
                    u46 = true

                    if not u45 then
                        local success_2, err_2 = pcall(function() -- Line: 136; upvalues: AvatarEditorService (upval)
                            return AvatarEditorService:GetOutfitsAsync(Enum.OutfitSource.Created, Enum.OutfitType.Avatar)
                        end)

                        if not success_2 then
                            warn("Avatar Switcher: failed to fetch first page of user outfits.", err_2)
                            u11(true)
                        else
                            u45 = err_2
                        end

                        if u45 then
                            CurrentPage = u45:GetCurrentPage()
                            u3(function(a1) -- Line: 149; upvalues: CurrentPage (val)
                                local v1 = table.clone(a1)

                                for i, j in CurrentPage do
                                    table.insert(
                                        v1,
                                        {id = j.Id, name = j.Name}
                                    )
                                end

                                return v1
                            end)

                            if u45.IsFinished then
                                u11(true)
                            end
                        end

                        u46 = false

                        return
                    end

                    if u45.IsFinished then
                        return
                    end

                    local success, err = pcall(function() -- Line: 128; upvalues: u45 (upval)
                        u45:AdvanceToNextPageAsync()
                    end)

                    if not success then
                        warn("Avatar Switcher: failed to fetch next page of user outfits.", err)
                        u11(true)
                    end

                    if u45 then
                        CurrentPage = u45:GetCurrentPage()
                        u3(function(a1) -- Line: 149; upvalues: CurrentPage (val)
                            local v1 = table.clone(a1)

                            for i, j in CurrentPage do
                                table.insert(
                                    v1,
                                    {id = j.Id, name = j.Name}
                                )
                            end

                            return v1
                        end)

                        if u45.IsFinished then
                            u11(true)
                        end
                    end

                    u46 = false
                end
            end
        else
            function()
                -- Line: 168
                -- upvalues: u46 (ref), u10 (val), u48 (ref), FFlagAXInventoryIncludeUnavailableItems (upval)
                -- upvalues: u89 (upval), Url (upval), HttpRbxApiService (upval), HttpService (upval)
                -- upvalues: FFlagAvatarSwitcherCounters (upval), sendAXCounterV2 (upval), Constants (upval), u11 (val)
                -- upvalues: u30 (val), InventoryItemAvailability (upval)
                -- upvalues: FFlagAvatarSwitcherExpiredItemsWarning (upval)
                -- upvalues: FFlagAvatarSwitcherAccurateAvatarWarning (upval), u3 (val), Cryo (upval), u7 (val)
                if not u46 and not u10(false) then
                    local R6, itemId, v1, v2
                    u46 = true
                    local u22 = u89
                        .. Url:makeQueryString({
                            pageToken = u48,
                            pageLimit = 25,
                            sortOption = "recentAdded",
                            ["itemCategories[0].itemType"] = "outfit",
                            ["itemCategories[0].itemSubType"] = 3,
                            includeUnavailableItems = if not FFlagAXInventoryIncludeUnavailableItems then nil else true,
                        })
                    local success, err = pcall(function()
                        -- Line: 184
                        -- upvalues: HttpRbxApiService (upval), u22 (val), HttpService (upval)
                        local AsyncFullUrl = HttpRbxApiService:GetAsyncFullUrl(u22)
                        return HttpService:JSONDecode(AsyncFullUrl)
                    end)

                    if not success then
                        warn("Avatar Switcher: failed to fetch user outfits.", err)

                        if FFlagAvatarSwitcherCounters then
                            sendAXCounterV2(Constants.Counters.OutfitFetchFailed)
                        end

                        u11(true)

                        u46 = false

                        return
                    end

                    if not err.nextPageToken then
                        u11(true)
                    else
                        u48 = err.nextPageToken
                    end

                    local avatarInventoryItems = err.avatarInventoryItems or {}
                    local u186 = {}
                    local u181 = {}
                    local v3 = u30(false)
                    local v4 = nil
                    local v5 = nil

                    for i, j in avatarInventoryItems, v4, v5 do
                        if j.availabilityStatus
                            ~= InventoryItemAvailability.PartiallyAvailableWithUnavailableSubitems then
                            R6 = if not j.outfitDetail then
                                Enum.HumanoidRigType.R15
                            else
                                if j.outfitDetail.playerAvatarType ~= "R6" then
                                    Enum.HumanoidRigType.R15
                                else
                                    Enum.HumanoidRigType.R6
                            v1 = false

                            if v3 == Enum.HumanoidRigType.R6 then
                                v1 = R6 == Enum.HumanoidRigType.R15
                            end

                            v2 = nil

                            if FFlagAvatarSwitcherExpiredItemsWarning then
                                v2 = j.availabilityStatus
                                    == InventoryItemAvailability.PartiallyAvailableWithExpiredSubitems
                            end

                            if FFlagAvatarSwitcherAccurateAvatarWarning
                                and j.outfitDetail
                                and j.outfitDetail.assets then
                                for k, n in j.outfitDetail.assets do
                                    table.insert(
                                        {},
                                        n.id
                                    )
                                end
                            end

                            table.insert(
                                u186,
                                {
                                    id = j.itemId,
                                    name = j.itemName,
                                    hasWarning = if not FFlagAvatarSwitcherExpiredItemsWarning then v1 else v1 or v2,
                                }
                            )

                            itemId = j.itemId
                            u181[itemId] = {
                                id = j.itemId,
                                name = j.itemName,
                                rigType = R6,
                                availabilityStatus = if not FFlagAvatarSwitcherExpiredItemsWarning then
                                    nil
                                else
                                    j.availabilityStatus,
                                assetIds = if not FFlagAvatarSwitcherAccurateAvatarWarning then nil else nil,
                            }
                        end
                    end

                    u3(function(a1) -- Line: 254; upvalues: Cryo (upval), u186 (val)
                        return Cryo.List.join(a1, u186)
                    end)

                    u7(function(a1) -- Line: 257; upvalues: Cryo (upval), u181 (val)
                        return Cryo.Dictionary.join(a1, u181)
                    end)

                    u46 = false
                end
            end,
        switchAvatar = function()
            -- Line: 265
            -- upvalues: u41 (val), u23 (val), FFlagAvatarSwitcherCounters (upval), sendAXCounterV2 (upval)
            -- upvalues: Constants (upval), u83 (upval), applyOutfit (upval), u35 (val)
            local u2 = u41(false)

            if not u2 then
                return
            end

            u23(true)

            if FFlagAvatarSwitcherCounters then
                sendAXCounterV2(Constants.Counters.SwitchAvatar)
            end

            if not u83 then
                applyOutfit(u2.id, u2.rigType)
            else
                local success, err = pcall(function() -- Line: 277; upvalues: applyOutfit (upval), u2 (val)
                    applyOutfit(u2.id, u2.rigType)
                end)

                if not success then
                    sendAXCounterV2(
                        Constants.Counters.ApplyOutfitFailed,
                        {errorMessage = tostring(err)}
                    )
                end
            end

            u35(u2.name)
            u23(false)
        end,
        fetchExperienceAvatarSupportType = function()
            -- Line: 291
            -- upvalues: HttpRbxApiService (upval), u92 (upval), HttpService (upval)
            -- upvalues: ExperienceAvatarSupportType (upval), u27 (val), u31 (val), FFlagAvatarSwitcherCounters (upval)
            -- upvalues: sendAXCounterV2 (upval), Constants (upval)
            local success, err = pcall(function()
                -- Line: 292
                -- upvalues: HttpRbxApiService (upval), u92 (upval), HttpService (upval)
                local AsyncFullUrl = HttpRbxApiService:GetAsyncFullUrl(u92)
                return HttpService:JSONDecode(AsyncFullUrl)
            end)

            if not success then
                u27(ExperienceAvatarSupportType.UnknownSupport)
                u31(nil)

                if FFlagAvatarSwitcherCounters then
                    sendAXCounterV2(Constants.Counters.AvatarSupportTypeFetchFailed)
                end

                return
            end

            local experienceAvatarSupportType = err.experienceAvatarSupportType
            u27(if experienceAvatarSupportType ~= 0 then if experienceAvatarSupportType ~= 2 then ExperienceAvatarSupportType.UnknownSupport else ExperienceAvatarSupportType.FullSupport else ExperienceAvatarSupportType.NoSupport)

            local experienceAvatarType = err.experienceAvatarType
            u31(if experienceAvatarType ~= 1 then if experienceAvatarType ~= 3 then nil else Enum.HumanoidRigType.R15 else Enum.HumanoidRigType.R6)

            if not FFlagAvatarSwitcherCounters then
                return
            end

            sendAXCounterV2(
                Constants.Counters.AvatarSupportTypeFetched,
                {
                    supportType = tostring(experienceAvatarSupportType),
                    avatarType = tostring(experienceAvatarType),
                }
            )
        end,
        clearPendingAvatarName = function() -- Line: 327; upvalues: u35 (val)
            u35(nil)
        end,
    }
end