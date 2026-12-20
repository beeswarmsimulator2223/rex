-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.InputDebug.InputDebugUtils
-- Decompile time: 7.63 ms

local u0 = {"left", "right", "middle"}
local u4 = {
    "A",
    "B",
    "X",
    "Y",
    "Back",
    "Guide",
    "Start",
    "L3",
    "R3",
    "LB",
    "RB",
    "Up",
    "Down",
    "Left",
    "Right",
    "Misc",
}
local u21 = {}

function u21.classifyDevice(a1) -- Line: 123; types: a1: table
    local usagePage = a1.usagePage
    local usage = a1.usage

    if usagePage ~= 1 then
        return "other"
    end

    if usage ~= 6 and usage ~= 7 then
        if usage ~= 1 and usage ~= 2 then
            if usage ~= 4 and usage ~= 5 then
                return "other"
            end

            return "gamepads"
        end

        return "mice"
    end

    return "keyboards"
end

function u21.groupDevices(a1) -- Line: 138; upvalues: u21 (val); types: a1: table
    local v1 = {keyboards = {}, mice = {}, gamepads = {}, other = {}}

    for i, v in ipairs(a1) do
        table.insert(v1[u21.classifyDevice(v)], v)
    end

    return v1
end

function u21.formatHex16(a1) -- Line: 152; types: a1: number?
    return string.format("0x%04X", a1 or 0)
end

function u21.formatHidUsage(a1) -- Line: 156; types: a1: number?
    local v1 = a1 or 0
    return string.format("0x%02X (%d)", v1, v1)
end

function u21.formatDeviceName(a1) -- Line: 161; types: a1: table?
    if a1 and a1.deviceName and a1.deviceName ~= "" then
        return a1.deviceName
    end

    return "Unknown"
end

function u21.formatSources(a1) -- Line: 168; upvalues: u21 (val); types: a1: table?
    if type(a1) == "table" and #a1 ~= 0 then
        local v1 = {}

        for i, v in ipairs(a1) do
            table.insert(v1, (u21.formatDeviceName(v)))
        end

        return table.concat(v1, ", ")
    end

    return "Unknown"
end

local function formatButtons(a1, a2) -- Line: 179; types: a1: table?, a2: table
    local v1

    if type(a1) ~= "table" then
        return ""
    end

    local v2 = {}

    for i, v in ipairs(a1) do
        v1 = a2[i] or tostring(i)

        if not v then
            table.insert(v2, v1)
        else
            table.insert(v2, (string.format("[%s]", v1)))
        end
    end

    return table.concat(v2, " ")
end

function u21.formatMouseButtons(a1) -- Line: 195; upvalues: formatButtons (val), u0 (val); types: a1: table?
    return formatButtons(a1, u0)
end

function u21.formatGamepadButtons(a1) -- Line: 199; upvalues: formatButtons (val), u4 (val); types: a1: table?
    return formatButtons(a1, u4)
end

local function formatDeviceCells(a1, a2) -- Line: 203; upvalues: u21 (val); types: a1: table, a2: boolean
    local v1 = {
        a1.product or "",
        a1.manufacturer or "",
        u21.formatHex16(a1.vendorId),
        (u21.formatHex16(a1.productId)),
    }

    if a2 then
        table.insert(v1, (tostring(a1.usagePage or 0)))
        table.insert(v1, (tostring(a1.usage or 0)))
    end

    return v1
end

local u32 = {"Product", "Manufacturer", "Vendor ID", "Product ID"}
local u37 = {"Product", "Manufacturer", "Vendor ID", "Product ID", "Usage Page", "Usage"}
local u44 = {"Key Name", "HID Usage", "Press Count", "Source Device(s)"}
local u49 = {"Device", "Delta", "Scroll", "Buttons"}
local u54 = {"Device", "Vendor ID", "Product ID", "Left Stick", "Right Stick", "Triggers", "Buttons"}

local function mapDeviceRows(a1, a2) -- Line: 223; upvalues: formatDeviceCells (val); types: a1: table, a2: boolean
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(v1, (formatDeviceCells(v, a2)))
    end

    return v1
end

function u21.buildEnumerationDisplay(a1)
    -- Line: 231
    -- upvalues: u21 (val), u37 (val), u32 (val), mapDeviceRows (val)
    -- types: a1: table
    local v1 = u21.groupDevices(a1)

    local function section(a1, a2, a3)
        -- Line: 233
        -- upvalues: u37 (upval), u32 (upval), mapDeviceRows (upval)
        -- types: a1: string, a2: table, a3: boolean
        return {
            emptyText = "None",
            title = a1,
            showUsage = a3,
            devices = a2,
            headers = if not a3 then u32 else u37,
            rows = mapDeviceRows(a2, a3),
        }
    end

    local v2 = {header = string.format("Connected HID Devices: %d", #a1)}
    local v3 = {}
    local keyboards = v1.keyboards
    local v4 = {
        title = "Keyboards",
        emptyText = "None",
        showUsage = false,
        devices = keyboards,
        headers = u32,
        rows = mapDeviceRows(keyboards, false),
    }
    local mice = v1.mice
    local v5 = {
        title = "Mice",
        emptyText = "None",
        showUsage = false,
        devices = mice,
        headers = u32,
        rows = mapDeviceRows(mice, false),
    }
    local gamepads = v1.gamepads
    local v6 = {
        title = "Gamepads",
        emptyText = "None",
        showUsage = false,
        devices = gamepads,
        headers = u32,
        rows = mapDeviceRows(gamepads, false),
    }
    local other = v1.other
    local v7 = {
        title = "Other Devices",
        emptyText = "None",
        showUsage = true,
        devices = other,
        headers = u37,
        rows = mapDeviceRows(other, true),
    }
    v3[1] = v4
    v3[2] = v5
    v3[3] = v6
    v3[4] = v7
    v2.sections = v3

    return v2
end

function u21.buildInspectionDisplay(a1, a2, a3)
    -- Line: 254
    -- upvalues: u21 (val), u44 (val), u49 (val), u54 (val)
    -- types: a1: table, a2: table, a3: table
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(
            v1,
            {
                v.keyName or "Unknown",
                u21.formatHidUsage(v.hidUsage),
                tostring(v.pressCount or 0),
                (u21.formatSources(v.sources)),
            }
        )
    end

    local v2 = {}

    for i2, i3 in ipairs(a2) do
        table.insert(
            v2,
            {
                u21.formatDeviceName(i3.source),
                string.format("(%d, %d)", i3.deltaX or 0, i3.deltaY or 0),
                string.format("(%d, %d)", i3.scrollDeltaX or 0, i3.scrollDeltaY or 0),
                (u21.formatMouseButtons(i3.buttons)),
            }
        )
    end

    local v3 = {}

    for i4, j in ipairs(a3) do
        table.insert(
            v3,
            {
                u21.formatDeviceName(j.source),
                u21.formatHex16(j.vendorId),
                u21.formatHex16(j.productId),
                string.format("(%d, %d)", j.leftX or 0, j.leftY or 0),
                string.format("(%d, %d)", j.rightX or 0, j.rightY or 0),
                string.format("L=%d  R=%d", j.triggerLeft or 0, j.triggerRight or 0),
                (u21.formatGamepadButtons(j.buttons)),
            }
        )
    end

    return {
        keyEmptyText = "No keys pressed",
        miceEmptyText = "No mouse activity",
        gamepadsEmptyText = "No gamepads connected",
        keysPressed = string.format("Keys pressed: %d", #a1),
        keyHeaders = u44,
        keyRows = v1,
        mouseHeaders = u49,
        mouseRows = v2,
        gamepadHeaders = u54,
        gamepadRows = v3,
    }
end

function u21.deepEqual(a1, a2) -- Line: 307; upvalues: u21 (val)
    if a1 == a2 then
        return true
    end

    if type(a1) == "table" and type(a2) == "table" then
        for k, v in pairs(a1) do
            if not u21.deepEqual(v, a2[k]) then
                return false
            end
        end

        for k2 in pairs(a2) do
            if a1[k2] == nil then
                return false
            end
        end

        return true
    end

    return false
end

return u21