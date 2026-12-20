-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.IXPNavigationUtils
-- Decompile time: 11.59 ms

local IXPService = game:GetService("IXPService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local useNavigation = (require(Parent.Navigation)).useNavigation
local u21 = {
    ExposureKind = {
        FlagLinked = "FlagLinked",
        BrowserTracker = "BrowserTracker",
        UserLayer = "UserLayer",
        Creator = "Creator",
    },
}
local u23 = {}

function u23.remove() -- Line: 102
end

local u25 = {
    [u21.ExposureKind.FlagLinked] = "LogFlagLinkedUserLayerExposure",
    [u21.ExposureKind.BrowserTracker] = "LogBrowserTrackerLayerExposure",
    [u21.ExposureKind.UserLayer] = "LogUserLayerExposure",
    [u21.ExposureKind.Creator] = "LogCreatorLayerExposure",
}
local u38 = IXPService

local function normalizeLayers(a1) -- Line: 119
    if type(a1) == "string" then
        return {a1}
    end

    return a1
end

local function isAnyFlagEnabled(a1) -- Line: 128
    if a1 == nil then
        return true
    end

    if type(a1) == "boolean" then
        return a1
    end

    for i, j in a1 do
        if j then
            return true
        end
    end

    return false
end

local function logExposure(a1, a2) -- Line: 146; upvalues: u21 (val), u25 (val), u38 (ref); types: a1: table
    local v1, v2
    local FlagLinked = a2 or u21.ExposureKind.FlagLinked
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = u25[FlagLinked]
        v2 = if not v1 then nil else u38[v1]

        if v2 then
            v2(u38, j)
        end
    end
end

function u21.createExposureHandler(a1, a2) -- Line: 167; upvalues: logExposure (val); types: a2: table?
    local u7 = if type(a1) ~= "string" then a1 else {a1}
    local flags = if not a2 then nil else a2.flags
    local kind = if not a2 then nil else a2.kind

    return function() -- Line: 175; upvalues: flags (val), logExposure (upval), u7 (val), kind (val)
        local v1

        if flags == nil then
            v1 = true
        elseif type(flags) ~= "boolean" then
            for i, j in flags do
                if j then
                    if true then
                        logExposure(u7, kind)
                    end

                    return
                end
            end

            v1 = false
        else
            v1 = flags
        end

        if v1 then
            logExposure(u7, kind)
        end
    end
end

function u21.useExposureOnFocus(a1, a2)
    -- Line: 193
    -- upvalues: useNavigation (val), React (val), u21 (val), RoactNavigation (val)
    -- types: a2: table?
    local u3 = useNavigation()
    local flags = if not a2 then nil else a2.flags
    local kind = if not a2 then nil else a2.kind
    local v1 = {u3, a1, flags, kind}

    React.useEffect(
        function()
            -- Line: 198
            -- upvalues: u3 (val), flags (val), u21 (upval), a1 (val), kind (val), RoactNavigation (upval)
            if u3 then
                local u33, v1

                if flags == nil then
                    v1 = true
                elseif type(flags) ~= "boolean" then
                    for i, j in flags do
                        if j then
                            if false then
                                return nil
                            end

                            v1 = u21.createExposureHandler(
                                a1,
                                {flags = flags, kind = kind}
                            )
                            u33 = u3.addListener(RoactNavigation.Events.WillFocus, v1)

                            if u3.isFocused and u3.isFocused() then
                                v1()
                            end

                            return function() -- Line: 213; upvalues: u33 (val)
                                u33.remove()
                            end
                        end
                    end

                    v1 = false
                else
                    v1 = flags
                end

                if v1 then
                    v1 = u21.createExposureHandler(
                        a1,
                        {flags = flags, kind = kind}
                    )
                    u33 = u3.addListener(RoactNavigation.Events.WillFocus, v1)

                    if u3.isFocused and u3.isFocused() then
                        v1()
                    end

                    return function() -- Line: 213; upvalues: u33 (val)
                        u33.remove()
                    end
                end
            end

            return nil
        end,
        v1
    )
end

function u21.registerExposureOnFocus(a1, a2, a3)
    -- Line: 231
    -- upvalues: u23 (val), RoactNavigation (val), u21 (val)
    -- types: a1: table?, a3: table?
    local v1

    if not a1 then
        return u23
    end

    local flags = if not a3 then nil else a3.flags

    if flags == nil then
        v1 = true
    elseif type(flags) ~= "boolean" then
        for i, j in flags do
            if j then
                if false then
                    return u23
                end

                return a1.addListener(RoactNavigation.Events.WillFocus, u21.createExposureHandler(a2, a3))
            end
        end

        v1 = false
    else
        v1 = flags
    end

    if not v1 then
        return u23
    end

    return a1.addListener(RoactNavigation.Events.WillFocus, u21.createExposureHandler(a2, a3))
end

function u21.setMocksForTesting(a1) -- Line: 251; upvalues: u38 (ref)
    u38 = a1 or u38
end

function u21.restoreDefaultsAfterTesting() -- Line: 255; upvalues: u38 (ref), IXPService (val)
    u38 = IXPService
end

return u21