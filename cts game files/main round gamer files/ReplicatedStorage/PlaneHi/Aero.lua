-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Aero
-- Decompile time: 8.09 ms

local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Parent = script.Parent
local Shadow = require(script.Shadow)
local u16 = {DEFAULT = "new"}

function u16.mode(a1) -- Line: 14; upvalues: u16 (val), RunService (val), Workspace (val)
    local AERO_MODEL = a1.AERO_MODEL or u16.DEFAULT

    if RunService:IsStudio() then
        local Attribute = Workspace:GetAttribute("Aero")

        if Attribute == "old" or Attribute == "new" or Attribute == "shadow" then
            AERO_MODEL = Attribute
        end
    end

    return AERO_MODEL
end

local function build(a1, a2, a3, ...)
    -- Line: 26
    -- upvalues: u16 (val), Parent (val), Shadow (val)
    -- types: a2: string, a3: string
    local v1 = u16.mode(a1)
    local v2 = require((Parent:FindFirstChild(a2)))

    if v1 == "old" then
        return v2.new(...)
    end

    local v3 = script:FindFirstChild(a3)

    if not v3 then
        return v2.new(...)
    end

    local v4 = require(v3)

    if v1 == "new" then
        return v4.new(...)
    end

    v3 = table.pack(...)
    v1 = v2.new(table.unpack(v3, 1, v3.n))
    local success, err = pcall(
        v4.new,
        v3[1],
        v3[2],
        v3[3],
        {shadow = true}
    )

    if success then
        return Shadow.wrap(v1, err, a3)
    end

    warn("[Aero] the new " .. a3 .. " failed to build, flying the old alone: " .. tostring(err))

    return v1
end

function u16.wings(a1, a2, a3) -- Line: 51; upvalues: build (val); types: a1: userdata
    return build(a2, "Wings", "Wing", a1, a2, a3)
end

function u16.fuselage(a1, a2, a3) -- Line: 55; upvalues: build (val); types: a1: userdata
    return build(a2, "Fuselage", "Body", a1, a2, a3)
end

u16.Shadow = Shadow

return u16