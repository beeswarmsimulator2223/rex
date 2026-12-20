-- Script path: game:GetService("CorePackages").Packages._Index["t-31ab8d40-1.2.6"].t
-- Decompile time: 21.77 ms

local _typeof = typeof

if not _typeof then
    _typeof = type
end

local function primitive(a1) -- Line: 6; upvalues: _typeof (val)
    return function(a1_2) -- Line: 7; upvalues: _typeof (upval), a1 (val)
        local v1 = _typeof(a1_2)

        if v1 == a1 then
            return true
        end

        return false, string.format("%s expected, got %s", a1, v1)
    end
end

local u4 = {}

function u4.any(a1) -- Line: 26
    if a1 ~= nil then
        return true
    end

    return false, "any expected, got nil"
end

local u6 = "boolean"

function u4.boolean(a1) -- Line: 7; upvalues: _typeof (val), u6 (val)
    local v1 = _typeof(a1)

    if v1 == u6 then
        return true
    end

    return false, string.format("%s expected, got %s", u6, v1)
end

local u8 = "thread"

function u4.thread(a1) -- Line: 7; upvalues: _typeof (val), u8 (val)
    local v1 = _typeof(a1)

    if v1 == u8 then
        return true
    end

    return false, string.format("%s expected, got %s", u8, v1)
end

local u10 = "function"

function u4.callback(a1) -- Line: 7; upvalues: _typeof (val), u10 (val)
    local v1 = _typeof(a1)

    if v1 == u10 then
        return true
    end

    return false, string.format("%s expected, got %s", u10, v1)
end

local u12 = "nil"

function u4.none(a1) -- Line: 7; upvalues: _typeof (val), u12 (val)
    local v1 = _typeof(a1)

    if v1 == u12 then
        return true
    end

    return false, string.format("%s expected, got %s", u12, v1)
end

local u14 = "string"

function u4.string(a1) -- Line: 7; upvalues: _typeof (val), u14 (val)
    local v1 = _typeof(a1)

    if v1 == u14 then
        return true
    end

    return false, string.format("%s expected, got %s", u14, v1)
end

local u16 = "table"

function u4.table(a1) -- Line: 7; upvalues: _typeof (val), u16 (val)
    local v1 = _typeof(a1)

    if v1 == u16 then
        return true
    end

    return false, string.format("%s expected, got %s", u16, v1)
end

local u18 = "userdata"

function u4.userdata(a1) -- Line: 7; upvalues: _typeof (val), u18 (val)
    local v1 = _typeof(a1)

    if v1 == u18 then
        return true
    end

    return false, string.format("%s expected, got %s", u18, v1)
end

function u4.number(a1) -- Line: 106; upvalues: _typeof (val)
    local v1 = _typeof(a1)

    if v1 ~= "number" then
        return false, string.format("number expected, got %s", v1)
    end

    if a1 == a1 then
        return true
    end

    return false, "unexpected NaN value"
end

function u4.nan(a1) -- Line: 126
    if a1 ~= a1 then
        return true
    end

    return false, "unexpected non-NaN value"
end

local u22 = "Axes"

function u4.Axes(a1) -- Line: 7; upvalues: _typeof (val), u22 (val)
    local v1 = _typeof(a1)

    if v1 == u22 then
        return true
    end

    return false, string.format("%s expected, got %s", u22, v1)
end

local u24 = "BrickColor"

function u4.BrickColor(a1) -- Line: 7; upvalues: _typeof (val), u24 (val)
    local v1 = _typeof(a1)

    if v1 == u24 then
        return true
    end

    return false, string.format("%s expected, got %s", u24, v1)
end

local u26 = "CFrame"

function u4.CFrame(a1) -- Line: 7; upvalues: _typeof (val), u26 (val)
    local v1 = _typeof(a1)

    if v1 == u26 then
        return true
    end

    return false, string.format("%s expected, got %s", u26, v1)
end

local u28 = "Color3"

function u4.Color3(a1) -- Line: 7; upvalues: _typeof (val), u28 (val)
    local v1 = _typeof(a1)

    if v1 == u28 then
        return true
    end

    return false, string.format("%s expected, got %s", u28, v1)
end

local u30 = "ColorSequence"

function u4.ColorSequence(a1) -- Line: 7; upvalues: _typeof (val), u30 (val)
    local v1 = _typeof(a1)

    if v1 == u30 then
        return true
    end

    return false, string.format("%s expected, got %s", u30, v1)
end

local u32 = "ColorSequenceKeypoint"

function u4.ColorSequenceKeypoint(a1) -- Line: 7; upvalues: _typeof (val), u32 (val)
    local v1 = _typeof(a1)

    if v1 == u32 then
        return true
    end

    return false, string.format("%s expected, got %s", u32, v1)
end

local u34 = "DockWidgetPluginGuiInfo"

function u4.DockWidgetPluginGuiInfo(a1) -- Line: 7; upvalues: _typeof (val), u34 (val)
    local v1 = _typeof(a1)

    if v1 == u34 then
        return true
    end

    return false, string.format("%s expected, got %s", u34, v1)
end

local u36 = "Faces"

function u4.Faces(a1) -- Line: 7; upvalues: _typeof (val), u36 (val)
    local v1 = _typeof(a1)

    if v1 == u36 then
        return true
    end

    return false, string.format("%s expected, got %s", u36, v1)
end

local u38 = "Instance"

function u4.Instance(a1) -- Line: 7; upvalues: _typeof (val), u38 (val)
    local v1 = _typeof(a1)

    if v1 == u38 then
        return true
    end

    return false, string.format("%s expected, got %s", u38, v1)
end

local u40 = "NumberRange"

function u4.NumberRange(a1) -- Line: 7; upvalues: _typeof (val), u40 (val)
    local v1 = _typeof(a1)

    if v1 == u40 then
        return true
    end

    return false, string.format("%s expected, got %s", u40, v1)
end

local u42 = "NumberSequence"

function u4.NumberSequence(a1) -- Line: 7; upvalues: _typeof (val), u42 (val)
    local v1 = _typeof(a1)

    if v1 == u42 then
        return true
    end

    return false, string.format("%s expected, got %s", u42, v1)
end

local u44 = "NumberSequenceKeypoint"

function u4.NumberSequenceKeypoint(a1) -- Line: 7; upvalues: _typeof (val), u44 (val)
    local v1 = _typeof(a1)

    if v1 == u44 then
        return true
    end

    return false, string.format("%s expected, got %s", u44, v1)
end

local u46 = "PathWaypoint"

function u4.PathWaypoint(a1) -- Line: 7; upvalues: _typeof (val), u46 (val)
    local v1 = _typeof(a1)

    if v1 == u46 then
        return true
    end

    return false, string.format("%s expected, got %s", u46, v1)
end

local u48 = "PhysicalProperties"

function u4.PhysicalProperties(a1) -- Line: 7; upvalues: _typeof (val), u48 (val)
    local v1 = _typeof(a1)

    if v1 == u48 then
        return true
    end

    return false, string.format("%s expected, got %s", u48, v1)
end

local u50 = "Random"

function u4.Random(a1) -- Line: 7; upvalues: _typeof (val), u50 (val)
    local v1 = _typeof(a1)

    if v1 == u50 then
        return true
    end

    return false, string.format("%s expected, got %s", u50, v1)
end

local u52 = "Ray"

function u4.Ray(a1) -- Line: 7; upvalues: _typeof (val), u52 (val)
    local v1 = _typeof(a1)

    if v1 == u52 then
        return true
    end

    return false, string.format("%s expected, got %s", u52, v1)
end

local u54 = "Rect"

function u4.Rect(a1) -- Line: 7; upvalues: _typeof (val), u54 (val)
    local v1 = _typeof(a1)

    if v1 == u54 then
        return true
    end

    return false, string.format("%s expected, got %s", u54, v1)
end

local u56 = "Region3"

function u4.Region3(a1) -- Line: 7; upvalues: _typeof (val), u56 (val)
    local v1 = _typeof(a1)

    if v1 == u56 then
        return true
    end

    return false, string.format("%s expected, got %s", u56, v1)
end

local u58 = "Region3int16"

function u4.Region3int16(a1) -- Line: 7; upvalues: _typeof (val), u58 (val)
    local v1 = _typeof(a1)

    if v1 == u58 then
        return true
    end

    return false, string.format("%s expected, got %s", u58, v1)
end

local u60 = "TweenInfo"

function u4.TweenInfo(a1) -- Line: 7; upvalues: _typeof (val), u60 (val)
    local v1 = _typeof(a1)

    if v1 == u60 then
        return true
    end

    return false, string.format("%s expected, got %s", u60, v1)
end

local u62 = "UDim"

function u4.UDim(a1) -- Line: 7; upvalues: _typeof (val), u62 (val)
    local v1 = _typeof(a1)

    if v1 == u62 then
        return true
    end

    return false, string.format("%s expected, got %s", u62, v1)
end

local u64 = "UDim2"

function u4.UDim2(a1) -- Line: 7; upvalues: _typeof (val), u64 (val)
    local v1 = _typeof(a1)

    if v1 == u64 then
        return true
    end

    return false, string.format("%s expected, got %s", u64, v1)
end

local u66 = "Vector2"

function u4.Vector2(a1) -- Line: 7; upvalues: _typeof (val), u66 (val)
    local v1 = _typeof(a1)

    if v1 == u66 then
        return true
    end

    return false, string.format("%s expected, got %s", u66, v1)
end

local u68 = "Vector3"

function u4.Vector3(a1) -- Line: 7; upvalues: _typeof (val), u68 (val)
    local v1 = _typeof(a1)

    if v1 == u68 then
        return true
    end

    return false, string.format("%s expected, got %s", u68, v1)
end

local u70 = "Vector3int16"

function u4.Vector3int16(a1) -- Line: 7; upvalues: _typeof (val), u70 (val)
    local v1 = _typeof(a1)

    if v1 == u70 then
        return true
    end

    return false, string.format("%s expected, got %s", u70, v1)
end

local u72 = "Enum"

function u4.Enum(a1) -- Line: 7; upvalues: _typeof (val), u72 (val)
    local v1 = _typeof(a1)

    if v1 == u72 then
        return true
    end

    return false, string.format("%s expected, got %s", u72, v1)
end

local u74 = "EnumItem"

function u4.EnumItem(a1) -- Line: 7; upvalues: _typeof (val), u74 (val)
    local v1 = _typeof(a1)

    if v1 == u74 then
        return true
    end

    return false, string.format("%s expected, got %s", u74, v1)
end

local u76 = "RBXScriptSignal"

function u4.RBXScriptSignal(a1) -- Line: 7; upvalues: _typeof (val), u76 (val)
    local v1 = _typeof(a1)

    if v1 == u76 then
        return true
    end

    return false, string.format("%s expected, got %s", u76, v1)
end

local u78 = "RBXScriptConnection"

function u4.RBXScriptConnection(a1) -- Line: 7; upvalues: _typeof (val), u78 (val)
    local v1 = _typeof(a1)

    if v1 == u78 then
        return true
    end

    return false, string.format("%s expected, got %s", u78, v1)
end

function u4.literal(...) -- Line: 406; upvalues: u4 (val)
    local v1
    local v2 = select("#", ...)

    if v2 == 1 then
        local u4_2 = ...
        return function(a1) -- Line: 410; upvalues: u4_2 (val)
            if a1 ~= u4_2 then
                return false, string.format("expected %s, got %s", tostring(u4_2), (tostring(a1)))
            end

            return true
        end
    end

    local v3 = {}

    for i = 1, v2 do
        v1 = select(i, ...)
        v3[i] = (u4.literal(v1))
    end

    return u4.union(unpack(v3))
end

u4.exactly = u4.literal

function u4.keyOf(a1) -- Line: 439; upvalues: u4 (val)
    local v1 = {}

    for k in pairs(a1) do
        v1[#v1 + 1] = k
    end

    return u4.literal(unpack(v1))
end

function u4.valueOf(a1) -- Line: 454; upvalues: u4 (val)
    local v1 = {}

    for k, v in pairs(a1) do
        v1[#v1 + 1] = v
    end

    return u4.literal(unpack(v1))
end

function u4.integer(a1) -- Line: 469; upvalues: u4 (val)
    local v1, v2 = u4.number(a1)

    if not v1 then
        return false, v2 or ""
    end

    if a1 % 1 == 0 then
        return true
    end

    return false, string.format("integer expected, got %s", a1)
end

function u4.numberMin(a1) -- Line: 488; upvalues: u4 (val)
    return function(a1_2) -- Line: 489; upvalues: u4 (upval), a1 (val)
        local v1, v2 = u4.number(a1_2)

        if not v1 then
            return false, v2 or ""
        end

        if a1 <= a1_2 then
            return true
        end

        return false, string.format("number >= %s expected, got %s", a1, a1_2)
    end
end

function u4.numberMax(a1) -- Line: 509; upvalues: u4 (val)
    return function(a1_2) -- Line: 510; upvalues: u4 (upval), a1 (val)
        local v1, v2 = u4.number(a1_2)

        if not v1 then
            return false, v2
        end

        if a1_2 <= a1 then
            return true
        end

        return false, string.format("number <= %s expected, got %s", a1, a1_2)
    end
end

function u4.numberMinExclusive(a1) -- Line: 530; upvalues: u4 (val)
    return function(a1_2) -- Line: 531; upvalues: u4 (upval), a1 (val)
        local v1, v2 = u4.number(a1_2)

        if not v1 then
            return false, v2 or ""
        end

        if a1 < a1_2 then
            return true
        end

        return false, string.format("number > %s expected, got %s", a1, a1_2)
    end
end

function u4.numberMaxExclusive(a1) -- Line: 551; upvalues: u4 (val)
    return function(a1_2) -- Line: 552; upvalues: u4 (upval), a1 (val)
        local v1, v2 = u4.number(a1_2)

        if not v1 then
            return false, v2 or ""
        end

        if a1_2 < a1 then
            return true
        end

        return false, string.format("number < %s expected, got %s", a1, a1_2)
    end
end

u4.numberPositive = u4.numberMinExclusive(0)
u4.numberNegative = u4.numberMaxExclusive(0)

function u4.numberConstrained(a1, a2) -- Line: 587; upvalues: u4 (val)
    assert(u4.number(a1) and u4.number(a2))

    local u17 = u4.numberMin(a1)
    local u22 = u4.numberMax(a2)

    return function(a1) -- Line: 591; upvalues: u17 (val), u22 (val)
        local v1, v2 = u17(a1)

        if not v1 then
            return false, v2 or ""
        end

        local v3, v4 = u22(a1)

        if not v3 then
            return false, v4 or ""
        end

        return true
    end
end

function u4.numberConstrainedExclusive(a1, a2) -- Line: 614; upvalues: u4 (val)
    assert(u4.number(a1) and u4.number(a2))

    local u17 = u4.numberMinExclusive(a1)
    local u22 = u4.numberMaxExclusive(a2)

    return function(a1) -- Line: 618; upvalues: u17 (val), u22 (val)
        local v1, v2 = u17(a1)

        if not v1 then
            return false, v2 or ""
        end

        local v3, v4 = u22(a1)

        if not v3 then
            return false, v4 or ""
        end

        return true
    end
end

function u4.match(a1) -- Line: 640; upvalues: u4 (val)
    assert((u4.string(a1)))
    return function(a1_2) -- Line: 642; upvalues: u4 (upval), a1 (val)
        local v1, v2 = u4.string(a1_2)

        if not v1 then
            return false, v2
        end

        if string.match(a1_2, a1) == nil then
            return false, string.format("\"%s\" failed to match pattern \"%s\"", a1_2, a1)
        end

        return true
    end
end

function u4.optional(a1) -- Line: 663; upvalues: u4 (val)
    assert((u4.callback(a1)))
    return function(a1_2) -- Line: 665; upvalues: a1 (val)
        if a1_2 == nil then
            return true
        end

        local v1, v2 = a1(a1_2)

        if v1 then
            return true
        end

        return false, string.format("(optional) %s", v2 or "")
    end
end

function u4.tuple(...) -- Line: 685
    local u0 = {}
    u0[1] = ...

    return function(...) -- Line: 687; upvalues: u0 (val)
        local v1, v2
        local v3 = {...}
        local v4 = #u0

        for i = 1, v4 do
            v1, v2 = u0[i](v3[i])

            if v1 == false then
                return false, string.format("Bad tuple index #%s:\n\t%s", i, v2 or "")
            end
        end

        return true
    end
end

function u4.keys(a1) -- Line: 706; upvalues: u4 (val)
    assert((u4.callback(a1)))
    return function(a1_2) -- Line: 708; upvalues: u4 (upval), a1 (val)
        local v1, v2
        local v3, v4 = u4.table(a1_2)

        if v3 == false then
            return false, v4 or ""
        end

        for k in pairs(a1_2) do
            v1, v2 = a1(k)

            if v1 == false then
                return false, string.format("bad key %s:\n\t%s", tostring(k), v2 or "")
            end
        end

        return true
    end
end

function u4.values(a1) -- Line: 732; upvalues: u4 (val)
    assert((u4.callback(a1)))
    return function(a1_2) -- Line: 734; upvalues: u4 (upval), a1 (val)
        local v1, v2
        local v3, v4 = u4.table(a1_2)

        if v3 == false then
            return false, v4 or ""
        end

        for k, v in pairs(a1_2) do
            v1, v2 = a1(v)

            if v1 == false then
                return false, string.format("bad value for key %s:\n\t%s", tostring(k), v2 or "")
            end
        end

        return true
    end
end

function u4.map(a1, a2) -- Line: 759; upvalues: u4 (val)
    assert(u4.callback(a1), (u4.callback(a2)))

    local u15 = u4.keys(a1)
    local u19 = u4.values(a2)

    return function(a1) -- Line: 763; upvalues: u15 (val), u19 (val)
        local v1, v2 = u15(a1)

        if not v1 then
            return false, v2 or ""
        end

        local v3, v4 = u19(a1)

        if not v3 then
            return false, v4 or ""
        end

        return true
    end
end

local u105 = u4.keys(u4.integer)

function u4.array(a1) -- Line: 787; upvalues: u4 (val), u105 (val)
    assert((u4.callback(a1)))

    local u10 = u4.values(a1)

    return function(a1) -- Line: 790; upvalues: u105 (upval), u10 (val)
        local v1, v2 = u105(a1)

        if v1 == false then
            return false, string.format("[array] %s", v2 or "")
        end

        local v3 = 0

        for i, v in ipairs(a1) do
            v3 = v3 + 1
        end

        for k in pairs(a1) do
            if not (k < 1) and not (v3 < k) then
                continue
            end

            return false, string.format("[array] key %s must be sequential", (tostring(k)))
        end

        local v4, v5 = u10(a1)

        if not v4 then
            return false, string.format("[array] %s", v5 or "")
        end

        return true
    end
end

local u109 = u4.array(u4.callback)

function u4.union(...) -- Line: 829; upvalues: u109 (val)
    local u0 = {}
    u0[1] = ...

    assert((u109(u0)))

    return function(a1) -- Line: 832; upvalues: u0 (val)
        for k, v in pairs(u0) do
            if v(a1) then
                return true
            end
        end

        return false, "bad type for union"
    end
end

u4.some = u4.union

function u4.intersection(...) -- Line: 854; upvalues: u109 (val)
    local u0 = {}
    u0[1] = ...

    assert((u109(u0)))

    return function(a1) -- Line: 857; upvalues: u0 (val)
        local v1, v2

        for k, v in pairs(u0) do
            v1, v2 = v(a1)

            if not v1 then
                return false, v2 or ""
            end
        end

        return true
    end
end

u4.every = u4.intersection
local u117 = u4.map(u4.any, u4.callback)

function u4.interface(a1) -- Line: 883; upvalues: u117 (val), u4 (val)
    assert((u117(a1)))
    return function(a1_2) -- Line: 885; upvalues: u4 (upval), a1 (val)
        local v1, v2
        local v3, v4 = u4.table(a1_2)

        if v3 == false then
            return false, v4 or ""
        end

        for k, v in pairs(a1) do
            v1, v2 = v(a1_2[k])

            if v1 == false then
                return false,
                    string.format("[interface] bad value for %s:\n\t%s", tostring(k), v2 or "")
            end
        end

        return true
    end
end

function u4.strictInterface(a1) -- Line: 908; upvalues: u117 (val), u4 (val)
    assert((u117(a1)))
    return function(a1_2) -- Line: 910; upvalues: u4 (upval), a1 (val)
        local v1, v2
        local v3, v4 = u4.table(a1_2)

        if v3 == false then
            return false, v4 or ""
        end

        for k, v in pairs(a1) do
            v1, v2 = v(a1_2[k])

            if v1 == false then
                return false,
                    string.format("[interface] bad value for %s:\n\t%s", tostring(k), v2 or "")
            end
        end

        for k2 in pairs(a1_2) do
            if not a1[k2] then
                return false, string.format("[interface] unexpected field '%s'", (tostring(k2)))
            end
        end

        return true
    end
end

function u4.instanceOf(a1, a2) -- Line: 941; upvalues: u4 (val)
    assert((u4.string(a1)))

    local u13 = nil

    if a2 ~= nil then
        u13 = u4.children(a2)
    end

    return function(a1_2) -- Line: 949; upvalues: u4 (upval), a1 (val), u13 (ref)
        local v1, v2 = u4.Instance(a1_2)

        if not v1 then
            return false, v2 or ""
        end

        if a1_2.ClassName ~= a1 then
            return false, string.format("%s expected, got %s", a1, a1_2.ClassName)
        end

        if u13 then
            local v3, v4 = u13(a1_2)

            if not v3 then
                return false, v4
            end
        end

        return true
    end
end

u4.instance = u4.instanceOf

function u4.instanceIsA(a1, a2) -- Line: 978; upvalues: u4 (val)
    assert((u4.string(a1)))

    local u13 = nil

    if a2 ~= nil then
        u13 = u4.children(a2)
    end

    return function(a1_2) -- Line: 986; upvalues: u4 (upval), a1 (val), u13 (ref)
        local v1, v2 = u4.Instance(a1_2)

        if not v1 then
            return false, v2 or ""
        end

        if not a1_2:IsA(a1) then
            return false, string.format("%s expected, got %s", a1, a1_2.ClassName)
        end

        if u13 then
            local v3, v4 = u13(a1_2)

            if not v3 then
                return false, v4
            end
        end

        return true
    end
end

function u4.enum(a1) -- Line: 1014; upvalues: u4 (val)
    assert((u4.Enum(a1)))
    return function(a1_2) -- Line: 1016; upvalues: u4 (upval), a1 (val)
        local v1, v2 = u4.EnumItem(a1_2)

        if not v1 then
            return false, v2
        end

        if a1_2.EnumType == a1 then
            return true
        end

        return false,
            string.format("enum of %s expected, got enum of %s", tostring(a1), (tostring(a1_2.EnumType)))
    end
end

local u127 = u4.tuple(u4.callback, u4.callback)

function u4.wrap(a1, a2) -- Line: 1041; upvalues: u127 (val)
    assert((u127(a1, a2)))
    return function(...) -- Line: 1043; upvalues: a2 (val), a1 (val)
        assert((a2(...)))
        return a1(...)
    end
end

function u4.strict(a1) -- Line: 1057
    return function(...) -- Line: 1058; upvalues: a1 (val)
        assert((a1(...)))
    end
end

local u133 = u4.map(u4.string, u4.callback)

function u4.children(a1) -- Line: 1077; upvalues: u133 (val), u4 (val)
    assert((u133(a1)))
    return function(a1_2) -- Line: 1080; upvalues: u4 (upval), a1 (val)
        local Name, v1, v2
        local v3, v4 = u4.Instance(a1_2)

        if not v3 then
            return false, v4 or ""
        end

        local v5 = {}

        for k, v in pairs(a1_2:GetChildren()) do
            Name = v.Name

            if a1[Name] then
                if v5[Name] then
                    return false,
                        string.format("Cannot process multiple children with the same name \"%s\"", Name)
                end

                v5[Name] = v
            end
        end

        for k2, i in pairs(a1) do
            v2, v1 = i(v5[k2])

            if not v2 then
                return false, string.format("[%s.%s] %s", a1_2:GetFullName(), k2, v1 or "")
            end
        end

        return true
    end
end

return u4