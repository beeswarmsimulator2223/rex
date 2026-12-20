-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Creators.createSaveAvatarFlowStore
-- Decompile time: 37.57 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local createSignal = (require(Parent.Signals)).createSignal

require(AvatarWorkshop.Stores.AvatarStateTypes)

local SaveAvatarFlowStepEnum = require(AvatarWorkshop.Enums.SaveAvatarFlowStepEnum)
local SaveOutfitFailureEnum = require(AvatarWorkshop.Enums.SaveOutfitFailureEnum)
local FFlagAXAvatarWorkshopPinning = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)

require(AvatarWorkshop.Stores.Creators.createWornOutfitStore)
require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)

return function(a1)
    -- Line: 72
    -- upvalues: createSignal (val), SaveOutfitFailureEnum (val), SaveAvatarFlowStepEnum (val)
    -- upvalues: FFlagAXAvatarWorkshopPinning (val)
    -- types: a1: table
    local u3, u4 = createSignal(nil)
    local v1, u8 = createSignal(nil)
    local v2, u12 = createSignal(nil)
    local u15, u16 = createSignal(nil)
    local u19, u20 = createSignal(false)
    local v3, u24 = createSignal(nil)
    local u25 = nil
    local u26 = ""
    local u27 = true
    local u28 = nil
    local u29 = false
    local u30 = 0

    local function close()
        -- Line: 94
        -- upvalues: u30 (ref), u25 (ref), u26 (ref), u27 (ref), u28 (ref), u29 (ref), u4 (val), u8 (val), u12 (val)
        -- upvalues: u16 (val), u20 (val)
        u30 = u30 + 1
        u25 = nil
        u26 = ""
        u27 = true
        u28 = nil
        u29 = false

        u4(nil)
        u8(nil)
        u12(nil)
        u16(nil)
        u20(false)
    end

    local function canRetry(a1) -- Line: 108; upvalues: SaveOutfitFailureEnum (upval), u27 (ref)
        if a1 == SaveOutfitFailureEnum.InvalidName then
            return u27
        end

        return a1 == SaveOutfitFailureEnum.SaveInProgress
    end

    local function showDuplicateNoticeIfWorn()
        -- Line: 117
        -- upvalues: u29 (ref), a1 (val), u8 (val), u4 (val), SaveAvatarFlowStepEnum (upval)
        if u29 then
            return false
        end

        local v1 = a1.wornOutfitStore.getWornOutfit(false)

        if v1 == nil then
            return false
        end

        u8(v1.itemName or "")
        u4(SaveAvatarFlowStepEnum.DuplicateNotice)

        return true
    end

    local function save()
        -- Line: 132
        -- upvalues: u25 (ref), u30 (ref), u16 (val), u20 (val), u4 (val), SaveAvatarFlowStepEnum (upval), a1 (val)
        -- upvalues: u26 (ref), u28 (ref), u27 (ref), u29 (ref), u8 (val), u12 (val)
        -- upvalues: FFlagAXAvatarWorkshopPinning (upval), u24 (val), SaveOutfitFailureEnum (upval)
        local v1 = u25

        if v1 == nil then
            return
        end

        local u1 = u30
        u16(nil)
        u20(false)
        u4(SaveAvatarFlowStepEnum.Saving)

        ;((a1.outfitSaverStore.saveAvatarAsOutfit(v1, u26)):andThen(function(a1)
            -- Line: 144
            -- upvalues: u30 (upval), u1 (val), u28 (upval), u26 (upval), u25 (upval), u27 (upval), u29 (upval)
            -- upvalues: u4 (upval), u8 (upval), u12 (upval), u16 (upval), u20 (upval)
            -- upvalues: FFlagAXAvatarWorkshopPinning (upval), u24 (upval), SaveOutfitFailureEnum (upval)
            -- upvalues: SaveAvatarFlowStepEnum (upval)
            if u30 ~= u1 then
                return
            end

            if not a1.success then
                local failure = a1.failure or SaveOutfitFailureEnum.Other
                u16(failure)
                u20(if failure ~= SaveOutfitFailureEnum.InvalidName then failure == SaveOutfitFailureEnum.SaveInProgress else u27)
                u4(SaveAvatarFlowStepEnum.SaveFailed)

                return
            end

            local v1 = u28
            local v2 = u26
            u30 = u30 + 1
            u25 = nil
            u26 = ""
            u27 = true
            u28 = nil
            u29 = false

            u4(nil)
            u8(nil)
            u12(nil)
            u16(nil)
            u20(false)

            if not FFlagAXAvatarWorkshopPinning or v1 == nil or a1.outfitId ~= nil then
                u24({name = v2})
            end

            if not v1 then
                return
            end

            if FFlagAXAvatarWorkshopPinning then
                v1(a1.outfitId)
                return
            end

            v1()
        end)):catch(function(a1)
            -- Line: 175
            -- upvalues: u30 (upval), u1 (val), u16 (upval), SaveOutfitFailureEnum (upval), u20 (upval), u4 (upval)
            -- upvalues: SaveAvatarFlowStepEnum (upval)
            if u30 ~= u1 then
                return
            end

            warn("createSaveAvatarFlowStore: saving the avatar failed:", a1)
            u16(SaveOutfitFailureEnum.Other)
            u20(false)
            u4(SaveAvatarFlowStepEnum.SaveFailed)
        end)
    end

    return {
        getStep = u3,
        getDuplicateOutfitName = v1,
        getDefaultName = v2,
        getSaveFailure = u15,
        getCanRetry = u19,
        getAddedAvatar = v3,
        dismissAddedAvatar = function() -- Line: 257; upvalues: u24 (val)
            u24(nil)
        end,
        start = function(a1_2)
            -- Line: 187
            -- upvalues: u3 (val), SaveAvatarFlowStepEnum (upval), u30 (ref), u25 (ref), u26 (ref), u27 (ref), u28 (ref)
            -- upvalues: u29 (ref), u4 (val), u8 (val), u12 (val), u16 (val), u20 (val), u24 (val), a1 (val)
            -- types: a1_2: table?
            local v1
            local v2 = u3(false)

            if v2 ~= nil and v2 ~= SaveAvatarFlowStepEnum.SaveFailed then
                return
            end

            u30 = u30 + 1
            u25 = nil
            u26 = ""
            u27 = true
            u28 = nil
            u29 = false

            u4(nil)
            u8(nil)
            u12(nil)
            u16(nil)
            u20(false)
            u24(nil)

            u28 = if not a1_2 then nil else a1_2.onSaved

            if not u29 then
                local v3 = a1.wornOutfitStore.getWornOutfit(false)

                if v3 ~= nil then
                    u8(v3.itemName or "")
                    u4(SaveAvatarFlowStepEnum.DuplicateNotice)

                    v1 = true
                else
                    v1 = false
                end
            else
                v1 = false
            end

            if not v1 then
                u4(SaveAvatarFlowStepEnum.AddAvatar)
            end
        end,
        confirmDuplicate = function() -- Line: 202; upvalues: u3 (val), SaveAvatarFlowStepEnum (upval), u29 (ref), u4 (val)
            if (u3(false)) == SaveAvatarFlowStepEnum.DuplicateNotice then
                u29 = true
                u4(SaveAvatarFlowStepEnum.AddAvatar)
            end
        end,
        confirmAvatar = function(a1_2, a2)
            -- Line: 209
            -- upvalues: u3 (val), SaveAvatarFlowStepEnum (upval), u29 (ref), a1 (val), u8 (val), u4 (val), u25 (ref)
            -- upvalues: u27 (ref), u26 (ref), save (val)
            -- types: a2: boolean
            local v1

            if (u3(false)) ~= SaveAvatarFlowStepEnum.AddAvatar then
                return
            end

            if not u29 then
                local v2 = a1.wornOutfitStore.getWornOutfit(false)

                if v2 ~= nil then
                    u8(v2.itemName or "")
                    u4(SaveAvatarFlowStepEnum.DuplicateNotice)

                    v1 = true
                else
                    v1 = false
                end
            else
                v1 = false
            end

            if v1 then
                return
            end

            u25 = a1_2

            if a2 then
                u4(SaveAvatarFlowStepEnum.NameAvatar)
                return
            end

            u26 = ""
            save()
        end,
        confirmName = function(a1)
            -- Line: 228
            -- upvalues: u3 (val), SaveAvatarFlowStepEnum (upval), u26 (ref), save (val)
            -- types: a1: string
            if (u3(false)) ~= SaveAvatarFlowStepEnum.NameAvatar then
                return
            end

            u26 = a1
            save()
        end,
        retry = function()
            -- Line: 236
            -- upvalues: u3 (val), SaveAvatarFlowStepEnum (upval), u19 (val), u15 (val), SaveOutfitFailureEnum (upval)
            -- upvalues: u16 (val), u20 (val), u12 (val), u26 (ref), u4 (val), save (val)
            if (u3(false)) == SaveAvatarFlowStepEnum.SaveFailed and u19(false) then
                if (u15(false)) ~= SaveOutfitFailureEnum.InvalidName then
                    save()
                    return
                end

                u16(nil)
                u20(false)
                u12(u26)
                u4(SaveAvatarFlowStepEnum.NameAvatar)
            end
        end,
        cancel = function()
            -- Line: 251
            -- upvalues: u3 (val), u30 (ref), u25 (ref), u26 (ref), u27 (ref), u28 (ref), u29 (ref), u4 (val), u8 (val)
            -- upvalues: u12 (val), u16 (val), u20 (val)
            if u3(false) ~= nil then
                u30 = u30 + 1
                u25 = nil
                u26 = ""
                u27 = true
                u28 = nil
                u29 = false

                u4(nil)
                u8(nil)
                u12(nil)
                u16(nil)
                u20(false)
            end
        end,
        dismissFailure = function()
            -- Line: 261
            -- upvalues: u3 (val), SaveAvatarFlowStepEnum (upval), u30 (ref), u25 (ref), u26 (ref), u27 (ref), u28 (ref)
            -- upvalues: u29 (ref), u4 (val), u8 (val), u12 (val), u16 (val), u20 (val)
            if (u3(false)) == SaveAvatarFlowStepEnum.SaveFailed then
                u30 = u30 + 1
                u25 = nil
                u26 = ""
                u27 = true
                u28 = nil
                u29 = false

                u4(nil)
                u8(nil)
                u12(nil)
                u16(nil)
                u20(false)
            end
        end,
    }
end