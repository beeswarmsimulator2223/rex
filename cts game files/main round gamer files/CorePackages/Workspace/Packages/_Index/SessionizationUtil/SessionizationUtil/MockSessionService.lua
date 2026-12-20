-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SessionizationUtil.SessionizationUtil.MockSessionService
-- Decompile time: 5.30 ms

local Parent = (script:FindFirstAncestor("SessionizationUtil")).Parent
local Signal = (require(Parent.AppCommonLib)).Signal
local u10 = {}
u10.__index = u10

function u10.new(a1, a2) -- Line: 10; upvalues: u10 (val); types: a1: string, a2: string
    local v1 = {
        sid = a1,
        tag = a2,
        metadata = {},
        children = {},
        timestamp = tick(),
    }
    local v2 = {__index = u10}

    setmetatable(v1, v2)

    return v1
end

function u10:addChild(a2, a3) -- Line: 27; upvalues: u10 (val)
    local v1 = u10.new(a2, a3)
    v1.parent = self
    self.children[a2] = v1
end

function u10:dump(a2, a3) -- Line: 34
    local v1 = a3 .. ("%* sid: %*, tag: %*\n"):format(a2, self.sid, self.tag)
    local v2 = a2 .. "----"

    for i, j in self.children do
        v1 = j:dump(v2, v1)
    end

    return v1
end

function findSid(a1, a2) -- Line: 44
    local v1

    if a1.sid == a2 then
        return a1
    end

    for i, j in a1.children do
        v1 = findSid(j, a2)

        if v1 ~= nil then
            return v1
        end
    end

    return nil
end

local u15 = {MOCK_ROOT_SID = "MOCK_ROOT_SID"}
u15.__index = u15

function u15.new() -- Line: 65; upvalues: u10 (val), u15 (val), Signal (val)
    local v1 = {
        mockRootNode = u10.new(u15.MOCK_ROOT_SID, u15.MOCK_ROOT_SID),
        SessionChangedSignal = Signal.new(),
    }
    local v2 = {__index = u15}

    setmetatable(v1, v2)

    return v1
end

function u15._resetMockData(a1) -- Line: 78; upvalues: u10 (val), u15 (val)
    a1.mockRootNode = u10.new(u15.MOCK_ROOT_SID, u15.MOCK_ROOT_SID)
end

function u15._findSid(a1, a2) -- Line: 82
    return findSid(a1.mockRootNode, a2)
end

function u15._dumpSessionTree(a1) -- Line: 86
    if a1.mockRootNode ~= nil then
        return a1.mockRootNode:dump("", "")
    end

    return "Root node is nil!"
end

function u15.GetRootSID(a1) -- Line: 94
    return a1.MOCK_ROOT_SID
end

function u15.SetSession(a1, a2, a3, a4) -- Line: 98
    (findSid(a1.mockRootNode, a2) or a1.mockRootNode):addChild(a3, a4)
end

function u15.ReplaceSession(a1, a2, a3) -- Line: 104
    local v1 = findSid(a1.mockRootNode, a2)

    if v1 ~= nil and v1.parent ~= nil then
        v1.parent.children[a2] = nil
        v1.parent:addChild(a2, a3)
    end
end

function u15:RemoveSession(a2) -- Line: 114
    local v1 = findSid(self.mockRootNode, a2)

    if v1 ~= nil then
        local parent = v1.parent

        if parent ~= nil then
            parent.children[a2] = nil
        end
    end
end

function u15.GetMetadata(a1, a2, a3) -- Line: 124
    local v1 = findSid(a1.mockRootNode, a2)

    if v1 ~= nil then
        return v1.metadata[a3]
    end

    return nil
end

function u15.SetMetadata(a1, a2, a3, a4) -- Line: 133
    local v1 = findSid(a1.mockRootNode, a2)

    if v1 ~= nil then
        v1.metadata[a3] = a4
    end
end

function u15.SessionExists(a1, a2) -- Line: 140
    return findSid(a1.mockRootNode, a2) ~= nil
end

function u15.RemoveSessionsWithMetadataKey(a1, a2) -- Line: 145
    local findNodeWithMetadataKey

    if a2 == nil then
        return
    end

    function findNodeWithMetadataKey(a1, a2) -- Line: 150; upvalues: findNodeWithMetadataKey (val)
        if a2 ~= nil then
            local v1

            if a2.metadata[a1] ~= nil then
                return a2
            end

            for i, j in a2.children do
                v1 = findNodeWithMetadataKey(a1, j)

                if v1 ~= nil then
                    return v1
                end
            end
        end

        return nil
    end

    local v1 = findNodeWithMetadataKey(a2, a1.mockRootNode)

    while v1 ~= nil do
        a1:RemoveSession(v1.sid)

        v1 = findNodeWithMetadataKey(a2, a1.mockRootNode)
    end
end

function u15.generateSessionInfoString(a1, a2, a3, a4, a5) -- Line: 174
    return ""
end

function u15.GetSessionTag(a1, a2) -- Line: 183
    local v1 = findSid(a1.mockRootNode, a2)

    if v1 ~= nil then
        return v1.tag
    end

    return ""
end

return u15