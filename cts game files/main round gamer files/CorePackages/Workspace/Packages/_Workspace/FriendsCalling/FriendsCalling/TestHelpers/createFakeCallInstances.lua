-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.TestHelpers.createFakeCallInstances
-- Decompile time: 4.74 ms

local function createFakeSignal() -- Line: 8
    local u0 = {}
    local u1 = 0

    return {
        Connect = function(a1, a2) -- Line: 13; upvalues: u1 (ref), u0 (val)
            u1 = u1 + 1
            local u4 = u1
            u0[u4] = a2

            return {
                Disconnect = function() -- Line: 18; upvalues: u0 (upval), u4 (val)
                    u0[u4] = nil
                end,
            }
        end,
        fire = function(...) -- Line: 24; upvalues: u0 (val)
            for i, j in table.clone(u0) do
                j(...)
            end
        end,
    }
end

local function createFakeInstance(a1, a2)
    -- Line: 33
    -- upvalues: createFakeSignal (val)
    -- types: a1: string, a2: table
    local u2 = {}
    local u4 = createFakeSignal()
    local u6 = createFakeSignal()
    local u8 = createFakeSignal()
    local u11 = table.clone(a2)
    u11.ClassName = a1
    u11.Changed = u4
    u11.ChildAdded = u6
    u11.ChildRemoved = u8

    function u11.GetChildren(a1) -- Line: 45; upvalues: u2 (val)
        return table.clone(u2)
    end

    function u11.addChild(a1) -- Line: 49; upvalues: u2 (val), u6 (val)
        table.insert(u2, a1)
        u6.fire(a1)
    end

    function u11.removeChild(a1) -- Line: 54; upvalues: u2 (val), u8 (val)
        local v1 = table.find(u2, a1)

        if v1 then
            table.remove(u2, v1)
            u8.fire(a1)
        end
    end

    function u11.setProperty(a1, a2) -- Line: 62; upvalues: u11 (val), u4 (val); types: a1: string
        u11[a1] = a2
        u4.fire(a1)
    end

    return u11
end

local FriendsCallingEndReason = Enum.FriendsCallingEndReason
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local FriendsCallingPhase = Enum.FriendsCallingPhase

return {
    createFakeCall = function(a1)
        -- Line: 78
        -- upvalues: FriendsCallingPhase (val), FriendsCallingEndReason (val), createFakeInstance (val)
        -- types: a1: table?
        local v1 = {
            CallId = "call-1",
            InitiatorUserId = 1,
            Volume = 1,
            IsDeafened = false,
            ConversationId = "",
            Phase = FriendsCallingPhase.Active,
            EndReason = FriendsCallingEndReason.None,
        }

        if a1 then
            for i, j in a1 do
                v1[i] = j
            end
        end

        return (createFakeInstance("FriendsCallingInstance", v1))
    end,
    createFakeInstance = createFakeInstance,
    createFakeParticipant = function(a1, a2)
        -- Line: 96
        -- upvalues: FriendsCallingParticipantStatus (val), createFakeInstance (val)
        -- types: a1: number, a2: table?
        local v1 = {
            Volume = 1,
            IsLocalMuted = false,
            IsSpeaking = false,
            UserId = a1,
            Status = FriendsCallingParticipantStatus.Joined,
        }
        v1.LeaveReason = {Name = "None"}
        v1.Error = {Name = "None"}

        if a2 then
            for i, j in a2 do
                v1[i] = j
            end
        end

        return (createFakeInstance("FriendsCallingParticipant", v1))
    end,
    enumItem = function(a1) -- Line: 74; types: a1: string
        return {Name = a1}
    end,
}