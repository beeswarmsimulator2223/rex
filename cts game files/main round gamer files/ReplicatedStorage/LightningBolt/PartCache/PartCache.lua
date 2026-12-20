-- Script path: game:GetService("ReplicatedStorage").LightningBolt.PartCache.PartCache
-- Decompile time: 26.29 ms

local Table = require(script.Parent:WaitForChild("Table"))
local u8 = {}
u8.__index = u8
u8.__type = "PartCache"
local u12 = CFrame.new((Vector3.new(0, 8999999488, 0)))

local function assertwarn(a1, a2) -- Line: 21; types: a2: string
    if not a1 then
        warn(a2)
    end
end

local function MakeFromTemplate(a1, a2) -- Line: 27; upvalues: u12 (val); types: a1: userdata, a2: userdata
    local v1 = a1:Clone()
    v1.CFrame = u12
    v1.Anchored = true
    v1.Parent = a2

    return v1
end

function u8.new(a1, a2, a3)
    -- Line: 36
    -- upvalues: u8 (val), Table (val), u12 (val)
    -- types: a1: userdata, a2: number?, a3: userdata?
    local CurrentCacheParent, Open, insert, v1
    local _workspace = a3 or workspace
    local v2 = false

    if a2 == a2 then
        v2 = false

        if a2 ~= nil then
            v2 = a2 > 0
        end
    end

    if not v2 then
        warn("invalid PrecreatedParts value!")
    end

    if not (a2 ~= 0) then
        warn("PrecreatedParts is 0! This may have adverse effects when initially using the cache.")
    end

    if not a1.Archivable then
        warn("The template's Archivable property has been set to false, which prevents it from being cloned. It will temporarily be set to true.")
    end

    local Archivable = a1.Archivable
    a1.Archivable = true
    local v3 = a1:Clone()
    a1.Archivable = Archivable
    local v4 = v3
    v3 = {
        ExpansionSize = 10,
        Open = {},
        InUse = {},
        CurrentCacheParent = _workspace,
        Template = v4,
    }

    setmetatable(v3, u8)

    for i = 1, a2 or 5 do
        insert = Table.insert
        Open = v3.Open
        CurrentCacheParent = v3.CurrentCacheParent
        v1 = v4:Clone()
        v1.CFrame = u12
        v1.Anchored = true
        v1.Parent = CurrentCacheParent

        insert(Open, v1)
    end

    v3.Template.Parent = nil

    return v3
end

function u8.GetPart(a1) -- Line: 69; upvalues: u8 (val), Table (val), u12 (val)
    local v1 = ("Cannot statically invoke method '%s' - It is an instance method. Call it on an instance of this class created via %s"):format("GetPart", "PartCache.new")
    assert((getmetatable(a1)) == u8, v1)

    if #a1.Open == 0 then
        local CurrentCacheParent, Open, Template, insert, v2

        if game:GetService("RunService"):IsStudio() then
            warn("No parts available in the cache! Creating [" .. a1.ExpansionSize .. "] new part instance(s) - this amount can be edited by changing the ExpansionSize property of the PartCache instance... (This cache now contains a grand total of " .. (tostring(#a1.Open + #a1.InUse + a1.ExpansionSize)) .. " parts.)")
        end

        local ExpansionSize_3 = a1.ExpansionSize

        for i = 1, ExpansionSize_3 do
            insert = Table.insert
            Open = a1.Open
            Template = a1.Template
            CurrentCacheParent = a1.CurrentCacheParent
            v2 = Template:Clone()
            v2.CFrame = u12
            v2.Anchored = true
            v2.Parent = CurrentCacheParent

            insert(Open, v2)
        end
    end

    local v3 = a1.Open[#a1.Open]
    a1.Open[#a1.Open] = nil

    Table.insert(a1.InUse, v3)

    return v3
end

function u8.ReturnPart(a1, a2)
    -- Line: 86
    -- upvalues: u8 (val), Table (val), u12 (val)
    -- types: a1: table, a2: userdata
    local v1 = ("Cannot statically invoke method '%s' - It is an instance method. Call it on an instance of this class created via %s"):format("ReturnPart", "PartCache.new")
    assert((getmetatable(a1)) == u8, v1)

    local v2 = Table.indexOf(a1.InUse, a2)

    if v2 == nil then
        error("Attempted to return part \"" .. a2.Name .. "\" (" .. (a2:GetFullName()) .. ") to the cache, but it's not in-use! Did you call this on the wrong part?")
        return
    end

    Table.remove(a1.InUse, v2)
    Table.insert(a1.Open, a2)

    a2.CFrame = u12
    a2.Anchored = true
end

function u8.SetCacheParent(a1, a2) -- Line: 100; upvalues: u8 (val); types: a1: table, a2: userdata
    local v1 = ("Cannot statically invoke method '%s' - It is an instance method. Call it on an instance of this class created via %s"):format("SetCacheParent", "PartCache.new")
    assert((getmetatable(a1)) == u8, v1)
    assert(a2:IsDescendantOf(workspace) or a2 == workspace, "Cache parent is not a descendant of Workspace! Parts should be kept where they will remain in the visible world.")

    a1.CurrentCacheParent = a2
    local v2 = #a1.Open

    for i = 1, v2 do
        a1.Open[i].Parent = a2
    end

    v2 = #a1.InUse

    for j = 1, v2 do
        a1.InUse[j].Parent = a2
    end
end

function u8.Expand(a1, a2) -- Line: 113; upvalues: u8 (val), Table (val), u12 (val); types: a1: table, a2: number
    local CurrentCacheParent, Open, Template, insert, v1
    local v2 = ("Cannot statically invoke method '%s' - It is an instance method. Call it on an instance of this class created via %s"):format("Expand", "PartCache.new")

    assert((getmetatable(a1)) == u8, v2)

    for i = 1, if a2 ~= nil then a2 else a1.ExpansionSize do
        insert = Table.insert
        Open = a1.Open
        Template = a1.Template
        CurrentCacheParent = a1.CurrentCacheParent
        v1 = Template:Clone()
        v1.CFrame = u12
        v1.Anchored = true
        v1.Parent = CurrentCacheParent

        insert(Open, v1)
    end
end

function u8.Dispose(a1) -- Line: 124; upvalues: u8 (val)
    local v1 = ("Cannot statically invoke method '%s' - It is an instance method. Call it on an instance of this class created via %s"):format("Dispose", "PartCache.new")
    assert((getmetatable(a1)) == u8, v1)

    local v2 = #a1.Open

    for i = 1, v2 do
        a1.Open[i]:Destroy()
    end

    v2 = #a1.InUse

    for j = 1, v2 do
        a1.InUse[j]:Destroy()
    end

    a1.Template:Destroy()

    a1.Open = {}
    a1.InUse = {}
    a1.CurrentCacheParent = nil
    a1.GetPart = nil
    a1.ReturnPart = nil
    a1.SetCacheParent = nil
    a1.Expand = nil
    a1.Dispose = nil
end

return u8