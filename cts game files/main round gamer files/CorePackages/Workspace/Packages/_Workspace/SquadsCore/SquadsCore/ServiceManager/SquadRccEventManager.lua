-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.ServiceManager.SquadRccEventManager
-- Decompile time: 2.54 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SocialService = game:GetService("SocialService")
local SharedFlags = require(Parent.SharedFlags)
local validateSquadId = require(SquadsCore.Common.validateSquadId)
local u18 = {}
u18.__index = u18
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = SharedFlags.FFlagPartyDevAPIToRespectThirdPartySettingsEnabled

function u18.new() -- Line: 29; upvalues: u18 (val)
    return (setmetatable(
        {isLeaveSquadPending = false, lastFiredSquadId = ""},
        u18
    ))
end

function u18.setLeaveSquadPendingAndFireEvent(a1, a2, a3) -- Line: 40; types: a1: table, a2: boolean, a3: boolean
    if a1:_setLeaveSquadPending(a2) then
        a1:fireSquadChangeEvent(nil, a3)
    end
end

function u18:fireSquadChangeEvent(a2, a3)
    -- Line: 46
    -- upvalues: validateSquadId (val), SocialService (val), FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (val)
    -- types: self: table, a2: string?, a3: boolean
    local v1 = a2 or ""
    local v2 = true

    if v1 ~= "" then
        v2 = validateSquadId(v1)
    end

    assert(v2, "Try to fire with wrong squadId")

    if v1 ~= "" then
        self:_setLeaveSquadPending(false)
    end

    if not self.isLeaveSquadPending then
        if self.lastFiredSquadId ~= v1 then
            self.lastFiredSquadId = v1
            SocialService:UpdatePlayerPartyData(v1, if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then nil else not a3)
        end
    elseif v1 ~= "" and self.lastFiredSquadId ~= v1 then
        self.lastFiredSquadId = v1
        SocialService:UpdatePlayerPartyData(v1, if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then nil else not a3)
    end
end

function u18:_setLeaveSquadPending(a2) -- Line: 63; types: self: table, a2: boolean
    if self.isLeaveSquadPending == a2 then
        return false
    end

    self.isLeaveSquadPending = a2

    return true
end

u18.default = u18.new()

return u18.default