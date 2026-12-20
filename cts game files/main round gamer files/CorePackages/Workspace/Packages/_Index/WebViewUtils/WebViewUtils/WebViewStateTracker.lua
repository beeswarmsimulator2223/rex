-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.WebViewUtils.WebViewUtils.WebViewStateTracker
-- Decompile time: 3.08 ms

local u0 = {}
local u1 = nil
local u2 = nil
local u3 = false
local u4 = nil

local function u6() -- Line: 17
    return os.clock()
end

function u0._setClockForTesting(a1) -- Line: 24; upvalues: u6 (ref); types: a1: function
    u6 = a1
end

function u0.markClosed() -- Line: 31; upvalues: u3 (ref), u1 (ref), u6 (ref), u4 (ref)
    if u3 or u1 == nil then
        u1 = u6()
    end

    u3 = false
    u4 = nil
end

function u0.updateMetadata(a1, a2, a3, a4)
    -- Line: 46
    -- upvalues: u4 (ref)
    -- types: a1: string, a2: string?, a3: boolean?, a4: boolean?
    u4 = {url = a1, title = a2, isVisible = a3, hasBackButton = a4}
end

function u0.markOpen(a1, a2, a3, a4)
    -- Line: 67
    -- upvalues: u3 (ref), u2 (ref), u6 (ref), u0 (val)
    -- types: a1: string, a2: string?, a3: boolean?, a4: boolean?
    if not u3 or u2 == nil then
        u2 = u6()
    end

    u3 = true
    u0.updateMetadata(a1, a2, a3, a4)
end

function u0.isOpen() -- Line: 79; upvalues: u3 (ref)
    return u3
end

function u0.wasLastClosed() -- Line: 87; upvalues: u1 (ref), u6 (ref)
    if u1 == nil then
        return -1
    end

    return u6() - u1
end

function u0.getOpenDuration() -- Line: 99; upvalues: u2 (ref), u6 (ref)
    if u2 == nil then
        return -1
    end

    return u6() - u2
end

function u0.wasClosedWithin(a1) -- Line: 112; upvalues: u1 (ref), u6 (ref); types: a1: number
    if u1 == nil then
        return false
    end

    return u6() - u1 <= a1
end

function u0.isOpenNoLongerThan(a1, a2)
    -- Line: 127
    -- upvalues: u3 (ref), u2 (ref), u6 (ref)
    -- types: a1: boolean, a2: number
    if not a1 then
        return u3
    end

    if u2 == nil then
        return false
    end

    if u3 and a2 <= u6() - u2 then
        return false
    end

    return u3
end

function u0.getWebViewMetadata() -- Line: 143; upvalues: u4 (ref)
    return u4
end

return u0