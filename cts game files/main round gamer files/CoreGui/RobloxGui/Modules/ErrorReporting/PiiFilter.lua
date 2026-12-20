-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ErrorReporting.PiiFilter
-- Decompile time: 3.95 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")

game:GetService("RunService")

local t = require(CorePackages.Packages.t)
local u40 = t.strictInterface({
    eraseTimeout = t.number,
    testHarness = t.optional(
        t.strictInterface({
            players = t.union(
                t.instanceOf("Players"),
                t.interface({
                    GetPlayers = t.callback,
                    GetPlayerByUserId = t.callback,
                    PlayerAdded = t.RBXScriptSignal,
                    PlayerRemoving = t.RBXScriptSignal,
                })
            ),
            wait = t.callback,
        })
    ),
})
local u41 = {}
u41.__index = u41

function u41.new(a1) -- Line: 50; upvalues: u40 (val), Players (val), u41 (val); types: a1: table
    assert((u40(a1)))
    return (setmetatable(
        {
            _playerCounter = 1,
            _eraseTimeout = a1.eraseTimeout,
            _trackedPii = {},
            _disambiguationIdentifiers = {},
            _waitFn = if a1.testHarness ~= nil then a1.testHarness.wait else wait,
            _players = if a1.testHarness ~= nil then a1.testHarness.players else Players,
        },
        u41
    ))
end

function u41:_addPlayerToEraseMap(a2) -- Line: 75; types: self: table, a2: userdata
    local _playerCounter = self._disambiguationIdentifiers[a2.UserId]

    if _playerCounter == nil then
        _playerCounter = self._playerCounter
        self._disambiguationIdentifiers[a2.UserId] = self._playerCounter
        self._playerCounter = self._playerCounter + 1
    end

    local _trackedPii = self._trackedPii
    local v1 = tostring(a2.UserId)
    _trackedPii[v1] = (string.format("UserId(%d)", _playerCounter))
    local _trackedPii_2 = self._trackedPii
    v1 = tostring(a2.Name)
    _trackedPii_2[v1] = (string.format("UserName(%d)", _playerCounter))
    local _trackedPii_3 = self._trackedPii
    v1 = tostring(a2.DisplayName)
    _trackedPii_3[v1] = (string.format("DisplayName(%d)", _playerCounter))
end

function u41:_removePlayerFromEraseMap(a2) -- Line: 88; types: self: table, a2: userdata
    self._trackedPii[(tostring(a2.UserId))] = nil
    self._trackedPii[(tostring(a2.Name))] = nil
    self._trackedPii[(tostring(a2.DisplayName))] = nil
end

function u41.startTracking(a1) -- Line: 94
    for i, v in ipairs(a1._players:GetPlayers()) do
        a1:_addPlayerToEraseMap(v)
    end

    a1._playerAddedConnection = a1._players.PlayerAdded:Connect(function(a1_2) -- Line: 99; upvalues: a1 (val)
        a1:_addPlayerToEraseMap(a1_2)
    end)
    a1._playerRemovingConnection = a1._players.PlayerRemoving:Connect(function(a1_2) -- Line: 103; upvalues: a1 (val)
        a1._waitFn(a1._eraseTimeout)

        if a1._players:GetPlayerByUserId(a1_2.UserId) == nil then
            a1:_removePlayerFromEraseMap(a1_2)
        end
    end)
end

function u41.stopTracking(a1) -- Line: 116
    a1._playerAddedConnection:Disconnect()
    a1._playerRemovingConnection:Disconnect()
end

function u41.cleanPii(a1, a2) -- Line: 121; types: a1: table, a2: string
    local v1 = a2

    for k, v in pairs(a1._trackedPii) do
        v1 = string.gsub(v1, k, v)
    end

    return v1
end

return u41