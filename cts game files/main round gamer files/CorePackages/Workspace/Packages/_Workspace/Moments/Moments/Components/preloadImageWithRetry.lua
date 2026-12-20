-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.preloadImageWithRetry
-- Decompile time: 3.42 ms

local ContentProvider = game:GetService("ContentProvider")
local u5 = {0.5, 1, 2}

local function isRetryable(a1) -- Line: 27
    local v1 = true

    if a1 ~= Enum.AssetFetchStatus.Failure then
        v1 = a1 == Enum.AssetFetchStatus.TimedOut
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 31
    -- upvalues: ContentProvider (val), u5 (val)
    -- types: a1: string, a2: table, a3: table?
    local AssetFetchStatus, v1, v2
    local contentProvider = if not a3 then
        ContentProvider
    else
        if not a3.contentProvider then ContentProvider else a3.contentProvider
    local retryDelays = if not a3 then
        u5
    else
        if not a3.retryDelays then u5 else a3.retryDelays
    local wait = if not a3 then
        task.wait
    else
        if not a3.wait then task.wait else a3.wait
    local v3 = #retryDelays + 1

    for i = 1, v3 do
        local u25 = nil
        pcall(function() -- Line: 40; upvalues: contentProvider (val), a1 (val), u25 (ref)
            contentProvider:PreloadAsync(
                {a1},
                function(a1_2, a2) -- Line: 41; upvalues: a1 (upval), u25 (upval)
                    if a1_2 == a1 then
                        u25 = a2
                    end
                end
            )
        end)

        if not a2.isCurrent() then
            return
        end

        AssetFetchStatus = contentProvider:GetAssetFetchStatus(a1)

        if u25 ~= Enum.AssetFetchStatus.Success
            and AssetFetchStatus ~= Enum.AssetFetchStatus.Success then
            v2 = u25
            v1 = true

            if v2 ~= Enum.AssetFetchStatus.Failure then
                v1 = v2 == Enum.AssetFetchStatus.TimedOut
            end

            if not v1 then
                v1 = true

                if AssetFetchStatus ~= Enum.AssetFetchStatus.Failure then
                    v1 = AssetFetchStatus == Enum.AssetFetchStatus.TimedOut
                end

                if not v1 then
                    return
                end
            end

            v1 = retryDelays[i]

            if v1 == nil then
                break
            end

            wait(v1)

            if a2.isCurrent() then
                continue
            end

            return
        end

        a2.onSuccess()

        return
    end

    a2.onGiveUp()
end