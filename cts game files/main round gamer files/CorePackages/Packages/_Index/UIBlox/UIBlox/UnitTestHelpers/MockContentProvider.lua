-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.UnitTestHelpers.MockContentProvider
-- Decompile time: 6.03 ms

local Parent_2 = script.Parent.Parent.Parent
local Roact = require(Parent_2.Roact)
local u7 = {}
u7.__index = u7

function u7.new(a1) -- Line: 38; upvalues: u7 (val)
    local v1 = {}
    local v2 = {__index = u7}

    setmetatable(v1, v2)

    v1.callback = a1
    v1.connected = true
    v1.isMock = 231

    return v1
end

function u7:Fire(a2) -- Line: 50
    if self.connected then
        self.callback(a2)
    end
end

function u7.Disconnect(a1) -- Line: 56
    a1.connected = false
end

local u11 = {}
u11.__index = u11

function u11.new() -- Line: 65; upvalues: u11 (val)
    local v1 = {}
    local v2 = {__index = u11}

    setmetatable(v1, v2)

    v1.connections = {}

    return v1
end

function u11.Connect(a1, a2) -- Line: 75; upvalues: u7 (val)
    local v1 = u7.new(a2)
    table.insert(a1.connections, v1)

    return v1
end

function u11:Fire(a2) -- Line: 81
    for i, j in self.connections do
        j:Fire(a2)
    end
end

local u15 = {}
u15.__index = u15

function u15.new(a1, a2, a3) -- Line: 92; upvalues: u15 (val)
    local v1 = {}
    local v2 = {__index = u15}

    setmetatable(v1, v2)

    v1.mockContentProviderProceedWithLoad = false
    v1.contentResolved = false
    v1.assetFetchStatuses = {}
    v1.signals = {}
    v1.preloadAsyncCalled = false
    v1.isMock = true
    v1.ultimatelySuccessfulContentIds = a1 or {}
    v1.ultimatelyTimedOutContentIds = a2 or {}
    v1.ultimatelyFailedContentIds = a3 or {}

    return v1
end

function u15.mockReload(a1, a2, a3) -- Line: 114
    a1.mockContentProviderProceedWithLoad = false
    a1:_staggeredProgress(nil, a2, a3 or Enum.AssetFetchStatus.Success)
end

function u15.proceedWithLoad(a1) -- Line: 120; upvalues: Roact (val)
    a1.mockContentProviderProceedWithLoad = true
    Roact.act(function() -- Line: 122
        task.wait(0.1)
    end)
end

function u15:_setAssetFetchStatus(a2, a3) -- Line: 127
    self.assetFetchStatuses[a2] = a3

    if self.signals[a2] then
        self.signals[a2]:Fire(a3)
    end
end

function u15:_staggeredProgress(a2, a3, a4) -- Line: 134
    self.contentResolved = false
    task.spawn(function() -- Line: 137; upvalues: self (val), a3 (val), a2 (val), a4 (val)
        while true do
            if not self.mockContentProviderProceedWithLoad then
                task.wait()
                continue
            end

            if self.contentResolved then
                break
            end

            self:_setAssetFetchStatus(a3, Enum.AssetFetchStatus.Loading)

            if a2 then
                a2(a3, Enum.AssetFetchStatus.Loading)
            end

            self.contentResolved = true
            self.mockContentProviderProceedWithLoad = false

            task.wait()
        end

        self:_setAssetFetchStatus(a3, a4)

        if a2 then
            a2(a3, a4)
        end

        self.mockContentProviderProceedWithLoad = false
    end)
end

function u15._makeMockSignal(a1) -- Line: 161; upvalues: u11 (val)
    return (u11.new())
end

function u15.GetAssetFetchStatusChangedSignal(a1, a2) -- Line: 166
    if a1.signals[a2] == nil then
        a1.signals[a2] = (a1:_makeMockSignal())
    end

    return a1.signals[a2]
end

function u15.GetAssetFetchStatus(a1, a2) -- Line: 173
    if a1.assetFetchStatuses[a2] ~= nil then
        return a1.assetFetchStatuses[a2]
    end

    return Enum.AssetFetchStatus.None
end

function u15.PreloadAsync(a1, a2, a3) -- Line: 181
    local Failure, Success, TimedOut
    a1.preloadAsyncCalled = true

    for i, v in ipairs(a2) do
        if a1.ultimatelySuccessfulContentIds[v] then
            Success = Enum.AssetFetchStatus.Success
            a1:_staggeredProgress(a3, v, Success)
        elseif a1.ultimatelyTimedOutContentIds[v] then
            TimedOut = Enum.AssetFetchStatus.TimedOut
            a1:_staggeredProgress(a3, v, TimedOut)
        elseif not a1.ultimatelyFailedContentIds[v] then
            task.delay(
                0,
                function() -- Line: 191; upvalues: a1 (val), v (val), a3 (val)
                    a1:_setAssetFetchStatus(v, Enum.AssetFetchStatus.Success)

                    if a3 then
                        a3(v, Enum.AssetFetchStatus.Success)
                    end
                end
            )
        else
            Failure = Enum.AssetFetchStatus.Failure
            a1:_staggeredProgress(a3, v, Failure)
        end
    end
end

return u15