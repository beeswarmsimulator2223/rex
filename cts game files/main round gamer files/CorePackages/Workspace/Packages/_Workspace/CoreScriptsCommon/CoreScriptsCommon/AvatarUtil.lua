-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsCommon.CoreScriptsCommon.AvatarUtil
-- Decompile time: 5.29 ms

local Players = game:GetService("Players")
local u5 = {}
u5.__index = u5

function u5.new(a1) -- Line: 17; upvalues: u5 (val); types: a1: userdata
    local u4 = setmetatable(
        {},
        u5
    )
    u4.player = a1
    u4.characterChangedEvent = Instance.new("BindableEvent")
    u4.eventQueued = false
    u4.connections = {}
    u4.connections.characterAddedConnection = a1.CharacterAdded:Connect(function(a1) -- Line: 30; upvalues: u4 (val)
        u4:onCharacterChanged(a1)
    end)
    u4.connections.characterAppearanceChangedConnection = a1.CharacterAppearanceLoaded:Connect(function(a1)
        -- Line: 35
        -- upvalues: u4 (val)
        u4:onCharacterChanged(a1)
    end)

    if u4.player.Character then
        u4:onCharacterChanged(u4.player.Character)
    end

    return u4
end

function u5:removeConnection(a2) -- Line: 47
    if self.connections[a2] then
        self.connections[a2]:Disconnect()

        self.connections[a2] = nil
    end
end

function u5:onCharacterChanged(a2) -- Line: 54; types: self: table, a2: userdata
    self:removeConnection("descendantAddedConnection")

    self.connections.descendantAddedConnection = a2.DescendantAdded:Connect(function(a1)
        -- Line: 57
        -- upvalues: self (val)
        self:onDescendantAdded(a1)
    end)
    self:removeConnection("descendantRemovedConnection")

    self.connections.descendantRemovedConnection = a2.DescendantRemoving:Connect(function(a1)
        -- Line: 62
        -- upvalues: self (val)
        self:onDescendantRemoving(a1)
    end)

    for k, v in pairs(a2:GetDescendants()) do
        self:onDescendantAdded(v)
    end

    self:fireCharacterChanged()
end

function u5:onDescendantAdded(a2) -- Line: 75; types: self: table, a2: userdata
    if a2:IsA("NumberValue") then
        local v1 = a2.Name .. "Connection"
        self:removeConnection(v1)

        self.connections[v1] = (a2.Changed:Connect(function() -- Line: 80; upvalues: self (val)
            self:fireCharacterChanged()
        end))
    end

    self:fireCharacterChanged()
end

function u5:onDescendantRemoving(a2) -- Line: 89; types: self: table, a2: userdata
    if a2:IsA("NumberValue") then
        self:removeConnection(a2.Name .. "Connection")
    end

    self:fireCharacterChanged()
end

function u5:fireCharacterChanged() -- Line: 100
    if self.eventQueued then
        return
    end

    self.eventQueued = true
    task.delay(
        0.1,
        function() -- Line: 107; upvalues: self (val)
            self.eventQueued = false
            local Character = self.player.Character

            if Character then
                self.characterChangedEvent:Fire(Character)
            end
        end
    )
end

local u12 = {}
u12.__index = u12

function u12.new() -- Line: 122; upvalues: u12 (val)
    local v1 = setmetatable(
        {},
        u12
    )
    v1.playerConnections = {}

    return v1
end

function u12.connectLocalCharacterChanges(a1, a2)
    -- Line: 133
    -- upvalues: Players (val)
    -- types: a1: table, a2: function
    local LocalPlayer = Players.LocalPlayer

    while not LocalPlayer do
        Players.Changed:Wait()

        LocalPlayer = Players.LocalPlayer
    end

    a1:connectPlayerCharacterChanges(LocalPlayer, a2)
end

function u12:connectPlayerCharacterChanges(a2, a3)
    -- Line: 148
    -- upvalues: u5 (val)
    -- types: self: table, a3: function
    if not self.playerConnections[a2] then
        self.playerConnections[a2] = (u5.new(a2))
    end

    self.playerConnections[a2].characterChangedEvent.Event:Connect(a3)
    self.playerConnections[a2]:fireCharacterChanged()
end

return u12