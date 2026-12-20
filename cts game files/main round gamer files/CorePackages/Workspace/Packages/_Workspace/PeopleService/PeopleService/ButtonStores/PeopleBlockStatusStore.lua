-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.ButtonStores.PeopleBlockStatusStore
-- Decompile time: 5.07 ms

local PeopleService = script:FindFirstAncestor("PeopleService")
local Parent = PeopleService.Parent
local Players = game:GetService("Players")
local Signals = require(Parent.Signals)
local BlockingUtility = require(Parent.BlockingUtility)
local Constants = require(PeopleService.Constants)
local PeopleBlockingModalManager = require(PeopleService.Integration.PeopleBlockingModalManager)
local PeopleAnalyticsManager = require(PeopleService.Analytics.PeopleAnalyticsManager)
local GetFFlagAddPeoplePageCardLayout = (require(PeopleService.Flags)).GetFFlagAddPeoplePageCardLayout

return ((function()
    -- Line: 31
    -- upvalues: Signals (val), BlockingUtility (val), PeopleBlockingModalManager (val)
    -- upvalues: GetFFlagAddPeoplePageCardLayout (val), Constants (val), Players (val), PeopleAnalyticsManager (val)
    local u0 = {}
    local u1 = nil

    local function onBlockStatusChanged(a1, a2) -- Line: 66; upvalues: u0 (ref); types: a1: number, a2: boolean
        if u0[a1] then
            u0[a1].setter(a2)
        end
    end

    local function initializeBlockStatusListener()
        -- Line: 120
        -- upvalues: BlockingUtility (upval), u1 (ref), onBlockStatusChanged (val)
        u1 = BlockingUtility:GetBlockedStatusChangedEvent():Connect(onBlockStatusChanged)
    end

    u1 = (BlockingUtility:GetBlockedStatusChangedEvent():Connect(onBlockStatusChanged))

    return {
        getPlayerBlockStatus = function(a1) -- Line: 39; upvalues: Signals (upval), u0 (ref), BlockingUtility (upval); types: a1: number
            if not a1 then
                return Signals.createSignal(false)
            end

            if u0[a1] then
                return u0[a1].getter
            end

            local v1 = BlockingUtility:IsPlayerBlockedByUserId(a1)
            local v2, v3 = Signals.createSignal(v1)
            u0[a1] = {getter = v2, setter = v3}

            return v2
        end,
        unblockPlayer = function(a1, a2)
            -- Line: 95
            -- upvalues: BlockingUtility (upval), Players (upval), PeopleAnalyticsManager (upval)
            -- upvalues: GetFFlagAddPeoplePageCardLayout (upval), u0 (ref)
            -- types: a1: userdata, a2: string?
            if not a1 then
                return
            end

            if BlockingUtility:UnblockPlayerAsync(a1) then
                local LocalPlayer = Players.LocalPlayer

                if LocalPlayer then
                    PeopleAnalyticsManager:trackUnblockUser(a1.UserId, LocalPlayer.UserId, if not GetFFlagAddPeoplePageCardLayout() then nil else a2)
                end

                if u0[a1.UserId] then
                    u0[a1.UserId].setter(false)
                end
            end
        end,
        blockPlayer = function(a1, a2)
            -- Line: 73
            -- upvalues: u0 (ref), PeopleBlockingModalManager (upval), GetFFlagAddPeoplePageCardLayout (upval)
            -- upvalues: Constants (upval)
            -- types: a1: userdata, a2: string?
            local v1 = {
                onBlockingSuccess = function() -- Line: 75; upvalues: u0 (upval), a1 (val)
                    if u0[a1.UserId] then
                        u0[a1.UserId].setter(true)
                    end
                end,
            }
            local v2 = PeopleBlockingModalManager.openModal(a1, if not GetFFlagAddPeoplePageCardLayout() then Constants.ANALYTICS.IN_GAME_MENU_NAME else a2, v1)

            if v2 then
                v2:catch(function(a1) -- Line: 88
                    warn("Block modal promise error:", a1)
                end)
            end
        end,
        cleanup = function() -- Line: 126; upvalues: u1 (ref), u0 (ref)
            if u1 then
                u1:Disconnect()

                u1 = nil
            end

            u0 = {}
        end,
    }
end)())