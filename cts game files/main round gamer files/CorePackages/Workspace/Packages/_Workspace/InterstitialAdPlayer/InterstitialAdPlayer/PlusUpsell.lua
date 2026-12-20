-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.PlusUpsell
-- Decompile time: 7.33 ms

local u0 = {GrantChecks = 5, GrantCheckSeconds = 1}

function u0.isSubscriber(a1) -- Line: 54; types: a1: table
    local v1 = a1.request("access-management/v1/feature-access?featureNames=IsRobloxPlusSubscribed&namespace=subscriptions/PlusSubscription")
    local responseBody = if typeof(v1) ~= "table" then nil else v1.responseBody
    local features = if typeof(responseBody) ~= "table" then nil else responseBody.features

    if typeof(features) == "table" and typeof(features[1]) == "table" then
        return features[1].access == "Granted"
    end

    return nil
end

function u0.open(a1, a2, a3, a4)
    -- Line: 66
    -- upvalues: u0 (val)
    -- types: a1: table, a2: number, a3: string, a4: table
    local u4 = false
    local u5 = false

    local function closed(a1) -- Line: 70; upvalues: u4 (ref), a4 (val); types: a1: boolean
        if not u4 then
            u4 = true
            a4.onClosed(a1)
        end
    end

    local function granted() -- Line: 76; upvalues: u4 (ref), u5 (ref), a1 (val), a3 (val), a4 (val)
        u4 = true

        if not u5 then
            u5 = true
            a1.count("subscribed", a3)
            a4.onSubscribed()
        end
    end

    local function grantChecksEnded() -- Line: 85; upvalues: u5 (ref), a4 (val)
        if not u5 and a4.onGrantChecksEnded then
            a4.onGrantChecksEnded()
        end
    end

    local function askOnce() -- Line: 90; upvalues: a1 (val), u0 (upval), u4 (ref), u5 (ref), a3 (val), a4 (val)
        a1.spawn(function()
            -- Line: 91
            -- upvalues: u0 (upval), a1 (upval), u4 (upval), u5 (upval), a3 (upval), a4 (upval)
            if u0.isSubscriber(a1) ~= true then
                if not u5 and a4.onGrantChecksEnded then
                    a4.onGrantChecksEnded()
                end

                return
            end

            u4 = true

            if u5 then
                return
            end

            u5 = true
            a1.count("subscribed", a3)
            a4.onSubscribed()
        end)
    end

    local success, err = pcall(
        a1.openUpsell,
        a2,
        function(a1_2)
            -- Line: 100
            -- upvalues: u4 (ref), u5 (ref), a1 (val), a3 (val), a4 (val), u0 (upval)
            -- types: a1_2: string
            if u4 then
                return
            end

            if a1_2 == "Succeeded" then
                u4 = true

                if u5 then
                    return
                end

                u5 = true
                a1.count("subscribed", a3)
                a4.onSubscribed()

                return
            end

            if a1_2 == "Dismissed" then
                if u4 then
                    return
                end

                u4 = true
                a4.onClosed(false)

                return
            end

            if a1_2 == "Attempted" then
                if not u4 then
                    u4 = true
                    a4.onClosed(true)
                end

                a1.spawn(function()
                    -- Line: 111
                    -- upvalues: u0 (upval), a1 (upval), u5 (upval), u4 (upval), a3 (upval), a4 (upval)
                    local GrantChecks = u0.GrantChecks

                    for i = 1, GrantChecks do
                        a1.wait(u0.GrantCheckSeconds)

                        if u5 then
                            return
                        end

                        if u0.isSubscriber(a1) == true then
                            u4 = true

                            if not u5 then
                                u5 = true
                                a1.count("subscribed", a3)
                                a4.onSubscribed()
                            end

                            return
                        end
                    end

                    if not u5 and a4.onGrantChecksEnded then
                        a4.onGrantChecksEnded()
                    end
                end)

                return
            end

            a1.countUnexpected(a1_2)

            if not u4 then
                u4 = true
                a4.onClosed(true)
            end

            a1.spawn(function()
                -- Line: 91
                -- upvalues: u0 (upval), a1 (upval), u4 (upval), u5 (upval), a3 (upval), a4 (upval)
                if u0.isSubscriber(a1) ~= true then
                    if not u5 and a4.onGrantChecksEnded then
                        a4.onGrantChecksEnded()
                    end

                    return
                end

                u4 = true

                if u5 then
                    return
                end

                u5 = true
                a1.count("subscribed", a3)
                a4.onSubscribed()
            end)
        end
    )

    if success then
        return function()
            -- Line: 136
            -- upvalues: u4 (ref), err (val), a1 (val), u0 (upval), u5 (ref), a3 (val), a4 (val)
            if u4 then
                return
            end

            u4 = true
            err()

            a1.spawn(function()
                -- Line: 91
                -- upvalues: u0 (upval), a1 (upval), u4 (upval), u5 (upval), a3 (upval), a4 (upval)
                if u0.isSubscriber(a1) ~= true then
                    if not u5 and a4.onGrantChecksEnded then
                        a4.onGrantChecksEnded()
                    end

                    return
                end

                u4 = true

                if u5 then
                    return
                end

                u5 = true
                a1.count("subscribed", a3)
                a4.onSubscribed()
            end)
        end
    end

    a1.countUnexpected("open_failed")

    return nil
end

return u0