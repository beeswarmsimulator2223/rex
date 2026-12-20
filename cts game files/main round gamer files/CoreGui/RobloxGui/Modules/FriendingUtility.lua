-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FriendingUtility
-- Decompile time: 2.84 ms

local HttpService = game:GetService("HttpService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local StarterGui = game:GetService("StarterGui")
local Players = game:GetService("Players")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local FFlagRemoveHardCodedFriendLimitPrompt = require(RobloxGui.Modules.Flags.FFlagRemoveHardCodedFriendLimitPrompt)
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local v1 = {}
v1.__index = v1
local u67 = (string.gsub(string.gsub(game:GetService("ContentProvider").BaseUrl:lower(), "http:", "https:"), "www", "friends"))
    .. "v1/users/{userId}/friends/count"

function v1.GetFriendCountAsync(a1, a2) -- Line: 25; upvalues: u67 (val), HttpRbxApiService (val), HttpService (val)
    local count = nil
    local success, err = pcall(function() -- Line: 28; upvalues: u67 (upval), a2 (val), HttpRbxApiService (upval)
        local v1 = string.gsub(u67, "{userId}", (tostring(a2)))
        return HttpRbxApiService:GetAsyncFullUrl(v1)
    end)

    if not success then
        print(u67, "failed because", err)
        return nil
    end

    local v1 = HttpService:JSONDecode(err)

    if v1.count then
        count = v1.count
    end

    return count
end

function v1.MaxFriendCount(a1) -- Line: 46; upvalues: FFlagRemoveHardCodedFriendLimitPrompt (val)
    assert(not FFlagRemoveHardCodedFriendLimitPrompt, "Should not call MaxFriendCount when FFlagRemoveHardCodedFriendLimitPrompt is enabled")
    return 200
end

local BindableEvent = Instance.new("BindableEvent")
local BindableEvent_2 = Instance.new("BindableEvent")

LocalPlayer.FriendStatusChanged:connect(function(a1, a2)
    -- Line: 54
    -- upvalues: BindableEvent (val), BindableEvent_2 (val)
    if a2 == Enum.FriendStatus.Friend then
        BindableEvent:Fire(a1)
        return
    end

    if a2 == Enum.FriendStatus.NotFriend then
        BindableEvent_2:Fire(a1)
    end
end)

StarterGui:RegisterGetCore(
    "PlayerFriendedEvent",
    function() -- Line: 62; upvalues: BindableEvent (val)
        return BindableEvent
    end
)

StarterGui:RegisterGetCore(
    "PlayerUnfriendedEvent",
    function() -- Line: 63; upvalues: BindableEvent_2 (val)
        return BindableEvent_2
    end
)

return v1