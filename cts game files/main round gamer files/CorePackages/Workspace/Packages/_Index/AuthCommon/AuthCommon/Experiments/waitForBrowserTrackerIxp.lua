-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Experiments.waitForBrowserTrackerIxp
-- Decompile time: 4.46 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)

local function isSettled(a1) -- Line: 27; types: a1: userdata
    local v1 = false

    if a1 ~= Enum.IXPLoadingStatus.None then
        v1 = a1 ~= Enum.IXPLoadingStatus.Pending
    end

    return v1
end

return function(a1, a2) -- Line: 40; upvalues: Promise (val); types: a2: number
    local u3 = os.clock()
    local BrowserTrackerLayerLoadingStatus = a1:GetBrowserTrackerLayerLoadingStatus()

    local function makeResult(a1)
        -- Line: 45
        -- upvalues: BrowserTrackerLayerLoadingStatus (val), u3 (val)
        -- types: a1: string
        local v1 = {}
        local v2 = true

        if a1 ~= "alreadyInitialized" then
            v2 = a1 == "initialized"
        end

        v1.ready = v2
        v1.outcome = a1
        v1.initialStatus = BrowserTrackerLayerLoadingStatus.Name
        v1.elapsedMs = math.floor(((os.clock()) - u3) * 1000)

        return v1
    end

    local v1 = false

    if BrowserTrackerLayerLoadingStatus ~= Enum.IXPLoadingStatus.None then
        v1 = BrowserTrackerLayerLoadingStatus ~= Enum.IXPLoadingStatus.Pending
    end

    if not v1 then
        return Promise.new(function(a1_2)
            -- Line: 60
            -- upvalues: BrowserTrackerLayerLoadingStatus (val), u3 (val), a1 (val), a2 (val)
            local u1 = nil
            local u2 = false

            local function finish(a1)
                -- Line: 63
                -- upvalues: u2 (ref), u1 (ref), a1_2 (val), BrowserTrackerLayerLoadingStatus (upval), u3 (upval)
                -- types: a1: string
                if u2 then
                    return
                end

                u2 = true

                if u1 then
                    u1:Disconnect()
                end

                local v1 = {}
                local v2 = true

                if a1 ~= "alreadyInitialized" then
                    v2 = a1 == "initialized"
                end

                v1.ready = v2
                v1.outcome = a1
                v1.initialStatus = BrowserTrackerLayerLoadingStatus.Name
                v1.elapsedMs = math.floor(((os.clock()) - u3) * 1000)

                a1_2(v1)
            end

            u1 = a1.OnBrowserTrackerLayerLoadingStatusChanged:Connect(function()
                -- Line: 77
                -- upvalues: a1 (upval), u2 (ref), u1 (ref), a1_2 (val), BrowserTrackerLayerLoadingStatus (upval)
                -- upvalues: u3 (upval)
                local BrowserTrackerLayerLoadingStatus_2 = a1:GetBrowserTrackerLayerLoadingStatus()
                local v1 = false

                if BrowserTrackerLayerLoadingStatus_2 ~= Enum.IXPLoadingStatus.None then
                    v1 = BrowserTrackerLayerLoadingStatus_2 ~= Enum.IXPLoadingStatus.Pending
                end

                if v1 then
                    v1 = if BrowserTrackerLayerLoadingStatus_2 ~= Enum.IXPLoadingStatus.Initialized then
                        "error"
                    else
                        "initialized"

                    if u2 then
                        return
                    end

                    u2 = true

                    if u1 then
                        u1:Disconnect()
                    end

                    local v2 = {}
                    local v3 = true

                    if v1 ~= "alreadyInitialized" then
                        v3 = v1 == "initialized"
                    end

                    v2.ready = v3
                    v2.outcome = v1
                    v2.initialStatus = BrowserTrackerLayerLoadingStatus.Name
                    v2.elapsedMs = math.floor(((os.clock()) - u3) * 1000)

                    a1_2(v2)
                end
            end)

            task.delay(
                a2,
                function()
                    -- Line: 84
                    -- upvalues: u2 (ref), u1 (ref), a1_2 (val), BrowserTrackerLayerLoadingStatus (upval), u3 (upval)
                    if u2 then
                        return
                    end

                    u2 = true

                    if u1 then
                        u1:Disconnect()
                    end

                    a1_2({
                        ready = false,
                        outcome = "timeout",
                        initialStatus = BrowserTrackerLayerLoadingStatus.Name,
                        elapsedMs = math.floor(((os.clock()) - u3) * 1000),
                    })
                end
            )
        end)
    end

    local resolve = Promise.resolve
    local v2 = if BrowserTrackerLayerLoadingStatus ~= Enum.IXPLoadingStatus.Initialized then
        "error"
    else
        "alreadyInitialized"
    local v3 = {}
    local v4 = true

    if v2 ~= "alreadyInitialized" then
        v4 = v2 == "initialized"
    end

    v3.ready = v4
    v3.outcome = v2
    v3.initialStatus = BrowserTrackerLayerLoadingStatus.Name
    v3.elapsedMs = math.floor(((os.clock()) - u3) * 1000)

    return resolve(v3)
end