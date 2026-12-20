-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.System.PymkNavigationBridge
-- Decompile time: 2.59 ms

local Parent = (script:FindFirstAncestor("SocialServerDrivenUi")).Parent
local Signal = require(Parent.AppCommonLib).Signal
local u10 = nil
local u11 = nil

local function getOpenProfileRequested() -- Line: 15; upvalues: u10 (ref), Signal (val)
    local v1 = u10

    if v1 ~= nil then
        return v1
    end

    local v2 = Signal.new()
    u10 = v2

    return v2
end

local function getOpenAddFriendsRequested() -- Line: 26; upvalues: u11 (ref), Signal (val)
    local v1 = u11

    if v1 ~= nil then
        return v1
    end

    local v2 = Signal.new()
    u11 = v2

    return v2
end

return {
    requestOpenProfile = function(a1, a2) -- Line: 37; upvalues: u10 (ref), Signal (val); types: a1: string
        local v1
        local v2 = u10

        if v2 == nil then
            local v3 = Signal.new()
            u10 = v3
            v1 = v3
        else
            v1 = v2
        end

        v1:fire({userId = a1, extraProps = a2})
    end,
    subscribeOpenProfile = function(a1) -- Line: 44; upvalues: u10 (ref), Signal (val); types: a1: function
        local v1
        local v2 = u10

        if v2 == nil then
            local v3 = Signal.new()
            u10 = v3
            v1 = v3
        else
            v1 = v2
        end

        return v1:connect(a1)
    end,
    requestOpenAddFriends = function() -- Line: 48; upvalues: u11 (ref), Signal (val)
        local v1
        local v2 = u11

        if v2 == nil then
            local v3 = Signal.new()
            u11 = v3
            v1 = v3
        else
            v1 = v2
        end

        v1:fire()
    end,
    subscribeOpenAddFriends = function(a1) -- Line: 52; upvalues: u11 (ref), Signal (val); types: a1: function
        local v1
        local v2 = u11

        if v2 == nil then
            local v3 = Signal.new()
            u11 = v3
            v1 = v3
        else
            v1 = v2
        end

        return v1:connect(a1)
    end,
}