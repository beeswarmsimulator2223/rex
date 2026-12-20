-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.shouldShowCrossAgeChatActivity
-- Decompile time: 1.75 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local FFlagExpChatUseGuacForCrossAgeChat = require(Parent.SharedFlags).FFlagExpChatUseGuacForCrossAgeChat
local u14 = nil

if FFlagExpChatUseGuacForCrossAgeChat then
    u14 = require(Parent.UniversalAppPolicy)
end

local IXPServiceWrapper = require(ExpChat.IXPServiceWrapper)
local u24 = game:DefineFastString("ExpChatCrossAgeChatActivityIXPLayerName", "User.Communication.AgeCheckedUser")
local u30 = game:DefineFastString("ExpChatCrossAgeChatActivityIXPLayerValue", "CrossAgeChatActivityEnabled")
local u31 = nil
local u32 = nil

local function fetchIXPData()
    -- Line: 21
    -- upvalues: u31 (ref), u32 (ref), IXPServiceWrapper (val), u24 (val), u30 (val)
    local success, err = pcall(function() -- Line: 22; upvalues: IXPServiceWrapper (upval), u24 (upval)
        return IXPServiceWrapper:GetLayerData(u24)
    end)
    u32 = err

    if success and u32 and u32[u30] ~= nil then
        IXPServiceWrapper:LogUserLayerExposure(u24)
        return u32[u30]
    end

    return false
end

return function()
    -- Line: 35
    -- upvalues: FFlagExpChatUseGuacForCrossAgeChat (val), u14 (ref), u31 (ref), u32 (ref), u30 (val)
    -- upvalues: fetchIXPData (val)
    if not FFlagExpChatUseGuacForCrossAgeChat
        or not u14.getAppFeaturePolicies().getShowCrossAgeChat() then
        return false
    end

    if u31 and u32 then
        return u32[u30]
    end

    return (fetchIXPData())
end