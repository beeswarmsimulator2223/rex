-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics.AnalyticsReporters.EventStream
-- Decompile time: 8.42 ms

local Parent = (script:FindFirstAncestor("Analytics")).Parent
local UserInputService = game:GetService("UserInputService")
local getPlatformTarget = if not require(Parent.SharedFlags).GetFFlagShareGetPlatformTargetImpl() then
    function() -- Line: 36; upvalues: UserInputService (val)
        local v1
        local None = Enum.Platform.None

        pcall(function() -- Line: 42; upvalues: None (ref), UserInputService (upval)
            None = UserInputService:GetPlatform()
        end)

        local v2 = true

        if None ~= Enum.Platform.Windows then
            v2 = None == Enum.Platform.OSX
        end

        local v3 = true

        if None ~= Enum.Platform.IOS then
            v3 = None == Enum.Platform.Android
        end

        v3 = v3 or None == Enum.Platform.UWP
        local v4 = true

        if None ~= Enum.Platform.XBox360 then
            v4 = None == Enum.Platform.XBoxOne
        end

        local EngineFeature = v4

        if not EngineFeature then
            EngineFeature = true

            if None ~= Enum.Platform.PS3 then
                EngineFeature = true

                if None ~= Enum.Platform.PS4 then
                    EngineFeature = game:GetEngineFeature("PlatformEnumPS5")
                        and None == Enum.Platform.PS5
                end
            end
        end

        local v5 = EngineFeature or None == Enum.Platform.WiiU

        if v2 then
            v1 = "client"
        elseif v3 then
            v1 = "mobile"
        elseif not v5 then
            local v6 = None
            v1 = "unknownLua" .. tostring(v6)
        else
            v1 = "console"
        end

        return v1
    end
else
    require(script.Parent.Parent.getPlatformTarget)
local u26 = {}
u26.__index = u26

function u26.new(a1) -- Line: 79; upvalues: u26 (val); types: a1: userdata
    local v1 = type(a1)
    local v2 = true

    if v1 ~= "table" then
        v2 = v1 == "userdata"
    end

    assert(v2, "Unexpected value for reportingService")

    local v3 = {_isEnabled = true, _reporter = a1}
    setmetatable(v3, u26)

    return v3
end

function u26.setEnabled(a1, a2) -- Line: 92; types: a1: table, a2: boolean
    assert(type(a2) == "boolean", "Expected isEnabled to be a boolean")

    a1._isEnabled = a2
end

function u26.setRBXEvent(a1, a2, a3, a4)
    -- Line: 100
    -- upvalues: getPlatformTarget (ref)
    -- types: a1: table, a2: string, a3: string, a4: table?
    local v1 = getPlatformTarget()
    local v2 = a4 or {}

    assert(type(a2) == "string", "Expected eventContext to be a string")
    assert(type(a3) == "string", "Expected eventName to be a string")
    assert(type(v2) == "table", "Expected additionalArgs to be a table")
    assert(a1._isEnabled, "This reporting service is disabled")
    a1._reporter:SetRBXEvent(v1, a2, a3, v2)
end

function u26.setRBXEventStream(a1, a2, a3, a4)
    -- Line: 116
    -- upvalues: getPlatformTarget (ref)
    -- types: a1: table, a2: string, a3: string, a4: table?
    local v1 = getPlatformTarget()
    local v2 = a4 or {}

    assert(type(a2) == "string", "Expected eventContext to be a string")
    assert(type(a3) == "string", "Expected eventName to be a string")
    assert(type(v2) == "table", "Expected additionalArgs to be a table")
    assert(a1._isEnabled, "This reporting service is disabled")
    a1._reporter:SetRBXEventStream(v1, a2, a3, v2)
end

function u26.releaseRBXEventStream(a1) -- Line: 129; upvalues: getPlatformTarget (ref)
    assert(a1._isEnabled, "This reporting service is disabled")
    a1._reporter:ReleaseRBXEventStream((getPlatformTarget()))
end

function u26.sendEventDeferred(a1, a2, a3, a4)
    -- Line: 138
    -- upvalues: getPlatformTarget (ref)
    -- types: a1: table, a2: string, a3: string, a4: table?
    local v1 = getPlatformTarget()
    local v2 = a4 or {}

    assert(type(a2) == "string", "Expected eventContext to be a string")
    assert(type(a3) == "string", "Expected eventName to be a string")
    assert(type(v2) == "table", "Expected additionalArgs to be a table")
    assert(a1._isEnabled, "This reporting service is disabled")
    a1._reporter:SendEventDeferred(v1, a2, a3, v2)
end

function u26.sendEventImmediately(a1, a2, a3, a4)
    -- Line: 154
    -- upvalues: getPlatformTarget (ref)
    -- types: a1: table, a2: string, a3: string, a4: table?
    local v1 = getPlatformTarget()
    local v2 = a4 or {}

    assert(type(a2) == "string", "Expected eventContext to be a string")
    assert(type(a3) == "string", "Expected eventName to be a string")
    assert(type(v2) == "table", "Expected additionalArgs to be a table")
    assert(a1._isEnabled, "This reporting service is disabled")
    a1._reporter:SendEventImmediately(v1, a2, a3, v2)
end

function u26.updateHeartbeatObject(a1, a2) -- Line: 168; types: a1: table, a2: table?
    local v1 = a2 or {}
    assert(type(v1) == "table", "Expected additionalArgs to be a table")
    assert(a1._isEnabled, "This reporting service is disabled")
    a1._reporter:UpdateHeartbeatObject(v1)
end

return u26