-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useIsAvatarChangeTimeoutActive
-- Decompile time: 3.02 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local useSignalState = require(Parent.SignalsReact).useSignalState
local getTimeoutStatusStore = require(AvatarExperienceCommon.Stores.TimeoutStatusStore.getTimeoutStatusStore)
local getTimeoutEndTime = require(AvatarExperienceCommon.Utils.getTimeoutEndTime)

local function getEndTimestampMillis(a1) -- Line: 16; types: a1: string?
    if not a1 then
        return nil
    end

    local success, err = pcall(function() -- Line: 21; upvalues: a1 (val)
        return DateTime.fromIsoDate(a1)
    end)

    if success and err then
        return err.UnixTimestampMillis
    end

    return nil
end

return function()
    -- Line: 28
    -- upvalues: getTimeoutStatusStore (val), useSignalState (val), getTimeoutEndTime (val), React (val)
    local UnixTimestampMillis
    local v1 = useSignalState(getTimeoutStatusStore().getStatus)
    local u20 = getTimeoutEndTime(if not v1.details then nil else v1.details.endDate, if not v1.timeoutAction then nil else v1.timeoutAction.endTime)

    if u20 then
        local success, err = pcall(function() -- Line: 21; upvalues: u20 (val)
            return DateTime.fromIsoDate(u20)
        end)
        UnixTimestampMillis = if not success then
            nil
        else
            if not err then nil else err.UnixTimestampMillis
    else
        UnixTimestampMillis = nil
    end

    local u34 = true

    if UnixTimestampMillis ~= nil then
        u34 = DateTime.now().UnixTimestampMillis < UnixTimestampMillis
    end

    local v2, u39 = React.useState(0)
    local v3 = {UnixTimestampMillis, u34, v2}

    React.useEffect(
        function() -- Line: 41; upvalues: u34 (val), UnixTimestampMillis (val), u39 (val)
            if u34 and UnixTimestampMillis ~= nil then
                local u10 = task.delay(
                    (UnixTimestampMillis - DateTime.now().UnixTimestampMillis) / 1000,
                    function() -- Line: 48; upvalues: u39 (upval)
                        u39(function(a1) -- Line: 49
                            return a1 + 1
                        end)
                    end
                )
                return function() -- Line: 54; upvalues: u10 (val)
                    task.cancel(u10)
                end
            end

            return nil
        end,
        v3
    )

    return u34
end