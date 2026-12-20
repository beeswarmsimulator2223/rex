-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.RobloxReactProfiling
-- Decompile time: 6.52 ms

local u44
local Parent_2 = script.Parent.Parent
local getComponentName = require(Parent_2.Shared).getComponentName
local ReactWorkTags = require(script.Parent.ReactWorkTags)

require(script.Parent.ReactInternalTypes)

local success, err = pcall(function() -- Line: 29
    return game:DefineFastInt("ReactMicroprofilerLevel5", 0)
end)

if not success then
    err = 0
end

function noop(...) -- Line: 43
end

local u23 = false
local u24 = nil
local u25 = 0

if err >= 5 then
    (game:GetService("RunService")).Heartbeat:Connect(function() -- Line: 52; upvalues: u25 (ref)
        u25 = 0
    end)
end

if not (err >= 5) then
    u44 = {}
    u44.profilebegin = noop
    u44.profileend = noop
else
    u44 = {}

    function u44.profilebegin(...) -- Line: 59; upvalues: u25 (ref)
        debug.profilebegin(...)

        u25 = u25 + 1
    end

    function u44.profileend() -- Line: 63; upvalues: u25 (ref)
        if u25 > 0 then
            debug.profileend()

            u25 = u25 - 1
        end
    end
end

function startTimerSampling(a1) -- Line: 75; upvalues: u23 (ref), u24 (ref); types: a1: function
    if u23 then
        warn("RobloxReactProfiling Timer Sampling already running.")
    end

    u23 = true
    u24 = a1
end

function endTimerSampling() -- Line: 83; upvalues: u23 (ref), u24 (ref)
    u23 = false
    u24 = nil
end

function getFirstStringKey(a1) -- Line: 88; types: a1: table
    for i, j in a1 do
        if type(i) == "string" then
            return i
        end
    end

    return nil
end

function startTimer(a1) -- Line: 97; upvalues: u23 (ref); types: a1: table
    if u23 then
        a1.startTime = os.clock()
    end
end

function endTimer(a1) -- Line: 102; upvalues: u23 (ref), u24 (ref); types: a1: table
    if u23 then
        a1.endTime = os.clock()

        if u24 then
            u24(a1)
        end
    end
end

function profileRootBeforeUnitOfWork(a1) -- Line: 111; upvalues: u44 (val)
    local current = a1.current
    local Name = nil

    if current then
        if current.memoizedProps then
            Name = getFirstStringKey(current.memoizedProps)
        end

        if Name == nil and current.stateNode and current.stateNode.containerInfo then
            Name = current.stateNode.containerInfo.Name
        end
    end

    if Name == "Folder" and current.child then
        local child = current.child
        local Name_2 = nil

        if child.memoizedProps then
            Name_2 = getFirstStringKey(child.memoizedProps)
        end

        if Name_2 == nil and child.stateNode and child.stateNode.containerInfo then
            Name_2 = child.stateNode.containerInfo.Name
        end

        if Name_2 ~= nil then
            Name = Name_2
        end
    end

    if Name == nil then
        return nil
    end

    local v1 = {startTime = 0, endTime = 0, id = Name}
    startTimer(v1)
    u44.profilebegin(Name)

    return v1
end

function profileRootAfterYielding(a1) -- Line: 165; upvalues: u44 (val); types: a1: table?
    if a1 then
        endTimer(a1)
        u44.profileend()
    end
end

function profileUnitOfWorkBefore(a1) -- Line: 172; upvalues: getComponentName (val), ReactWorkTags (val), u44 (val)
    local v1 = getComponentName(a1.type)

    if a1.key then
        v1 = (tostring(a1.key)) .. "=" .. (v1 or "?")
    end

    local v2 = nil

    if a1.stateNode then
        if a1.tag == ReactWorkTags.HostComponent or a1.tag == ReactWorkTags.HostText then
            local v3 = a1.stateNode:FindFirstAncestorWhichIsA("LayerCollector")

            if v3 then
                v2 = "[" .. (v3:GetFullName()) .. "] "
            end
        end
    end

    if v2 then
        v1 = v2 .. " : " .. (v1 or "?")
    end

    if v1 == nil then
        return false
    end

    u44.profilebegin(v1)

    return true
end

function profileUnitOfWorkAfter(a1) -- Line: 205; upvalues: u44 (val); types: a1: boolean
    if a1 then
        u44.profileend()
    end
end

function profileCommitBefore() -- Line: 211; upvalues: u44 (val)
    u44.profilebegin("Commit")
end

function profileCommitAfter() -- Line: 214; upvalues: u44 (val)
    u44.profileend()
end

return {
    startTimerSampling = startTimerSampling,
    endTimerSampling = endTimerSampling,
    profileRootBeforeUnitOfWork = if not (err >= 1) then noop else profileRootBeforeUnitOfWork,
    profileRootAfterYielding = if not (err >= 1) then noop else profileRootAfterYielding,
    enableUnitOfWorkProfiling = err >= 10,
    profileUnitOfWorkBefore = if not (err >= 10) then noop else profileUnitOfWorkBefore,
    profileUnitOfWorkAfter = if not (err >= 10) then noop else profileUnitOfWorkAfter,
    profileCommitBefore = if not (err >= 5) then noop else profileCommitBefore,
    profileCommitAfter = if not (err >= 5) then noop else profileCommitAfter,
}