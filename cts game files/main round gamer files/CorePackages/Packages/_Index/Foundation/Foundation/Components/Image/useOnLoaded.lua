-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Image.useOnLoaded
-- Decompile time: 2.80 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local ContentProvider = require(Foundation.Utility.Wrappers).Services.ContentProvider

require(Foundation.Components.Types)

local function isFinalAssetFetchStatus(a1) -- Line: 21
    local v1 = true

    if a1 ~= Enum.AssetFetchStatus.Success then
        v1 = true

        if a1 ~= Enum.AssetFetchStatus.Failure then
            v1 = a1 == Enum.AssetFetchStatus.TimedOut
        end
    end

    return v1
end

local function attachOnLoaded(a1, a2) -- Line: 27; upvalues: ContentProvider (val); types: a1: string?, a2: function
    if a1 == nil then
        return
    end

    local AssetFetchStatus = ContentProvider:GetAssetFetchStatus(a1)
    local v1 = true

    if AssetFetchStatus ~= Enum.AssetFetchStatus.Success then
        v1 = true

        if AssetFetchStatus ~= Enum.AssetFetchStatus.Failure then
            v1 = AssetFetchStatus == Enum.AssetFetchStatus.TimedOut
        end
    end

    if not v1 then
        return (ContentProvider:GetAssetFetchStatusChangedSignal(a1)):Connect(function(a1)
            -- Line: 41
            -- upvalues: a2 (val)
            local v1 = true

            if a1 ~= Enum.AssetFetchStatus.Success then
                v1 = true

                if a1 ~= Enum.AssetFetchStatus.Failure then
                    v1 = a1 == Enum.AssetFetchStatus.TimedOut
                end
            end

            if v1 then
                a2(a1)
            end
        end)
    end

    a2(AssetFetchStatus)
end

return function(a1, a2)
    -- Line: 48
    -- upvalues: React (val), ReactIs (val), attachOnLoaded (val)
    -- types: a2: function?
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 49; upvalues: a2 (val), ReactIs (upval), a1 (val), attachOnLoaded (upval), React (upval)
            if not a2 then
                return
            end

            local u1 = nil

            local function disconnectConnection() -- Line: 55; upvalues: u1 (ref)
                if u1 then
                    u1:Disconnect()

                    u1 = nil
                end
            end

            local function handleFinalStatus(a1) -- Line: 62; upvalues: u1 (ref), a2 (upval)
                if u1 then
                    u1:Disconnect()

                    u1 = nil
                end

                a2(a1)
            end

            if not ReactIs.isBinding(a1) then
                u1 = attachOnLoaded(a1, handleFinalStatus)
                return function() -- Line: 84; upvalues: u1 (ref)
                    if u1 then
                        u1:Disconnect()

                        u1 = nil
                    end
                end
            end

            u1 = attachOnLoaded(a1:getValue(), handleFinalStatus)
            local u20 = React.__subscribeToBinding(
                a1,
                function(a1)
                    -- Line: 71
                    -- upvalues: u1 (ref), attachOnLoaded (upval), handleFinalStatus (val)
                    -- types: a1: string
                    if u1 then
                        u1:Disconnect()

                        u1 = nil
                    end

                    u1 = attachOnLoaded(a1, handleFinalStatus)
                end
            )

            return function() -- Line: 76; upvalues: u20 (val), u1 (ref)
                u20()

                if u1 then
                    u1:Disconnect()

                    u1 = nil
                end
            end
        end,
        v1
    )
end