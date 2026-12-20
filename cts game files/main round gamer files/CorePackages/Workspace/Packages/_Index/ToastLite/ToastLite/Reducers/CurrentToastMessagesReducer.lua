-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ToastLite.ToastLite.Reducers.CurrentToastMessagesReducer
-- Decompile time: 3.70 ms

local Parent = script:FindFirstAncestor("ToastLite").Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local ToastRodux = require(Parent.ToastRodux)

local function messagesAreEqual(a1, a2) -- Line: 8
    local v1 = false

    if a1.toastTitle == a2.toastTitle then
        v1 = false

        if a1.toastSubtitle == a2.toastSubtitle then
            v1 = a1.toastType == a2.toastType
        end
    end

    return v1
end

local function messageIsAlreadyPresent(a1, a2) -- Line: 14
    local v1
    local v2 = a2

    for i, v in ipairs(a1) do
        v1 = false

        if v.toastTitle == v2.toastTitle then
            v1 = false

            if v.toastSubtitle == v2.toastSubtitle then
                v1 = v.toastType == v2.toastType
            end
        end

        if v1 then
            return true
        end
    end

    return false
end

local u17 = 0
local createReducer = Rodux.createReducer
local v1 = {}

v1[ToastRodux.Actions.SetCurrentToastMessage.name] = function(a1, a2) -- Line: 26; upvalues: Cryo (val), u17 (ref)
    local v1
    local v2 = Cryo.Dictionary.join(
        a2.toastMessage,
        {sequenceNumber = u17}
    )
    u17 = u17 + 1
    local v3 = a1

    for i, v in ipairs(a1) do
        v1 = false

        if v.toastTitle == v2.toastTitle then
            v1 = false

            if v.toastSubtitle == v2.toastSubtitle then
                v1 = v.toastType == v2.toastType
            end
        end

        if v1 then
            if true then
                return v3
            end

            return Cryo.List.join(
                v3,
                {v2}
            )
        end
    end

    if false then
        return v3
    end

    return Cryo.List.join(
        v3,
        {v2}
    )
end

v1[ToastRodux.Actions.RemoveCurrentToastMessage.name] = function(a1, a2) -- Line: 39; upvalues: Cryo (val)
    if #a1 == 0 then
        return a1
    end

    return Cryo.List.removeIndex(a1, 1)
end

v1[ToastRodux.Actions.RemoveAllToastMessages.name] = function(a1, a2) -- Line: 46
    return {}
end

return (createReducer(
    {},
    v1
))