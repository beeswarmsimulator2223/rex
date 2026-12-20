-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Reactions.reactionExplosionTicker
-- Decompile time: 3.31 ms

local RunService = game:GetService("RunService")

local function createTicker(a1) -- Line: 32; upvalues: RunService (val); types: a1: table?
    local stepSignal = if a1 == nil then nil else a1.stepSignal
    local clock = if a1 == nil then nil else a1.clock

    if not clock then
        clock = os.clock
    end

    local u8 = {}
    local u9 = nil

    local function connectIfNeeded()
        -- Line: 48
        -- upvalues: u9 (ref), u8 (val), stepSignal (val), RunService (upval), clock (val)
        if u9 == nil and #u8 ~= 0 then
            u9 = (stepSignal or RunService.PreRender):Connect(function()
                -- Line: 53
                -- upvalues: clock (upval), u8 (upval)
                local v1 = clock()

                for i, j in table.clone(u8) do
                    j(v1)
                end
            end)
        end
    end

    local function disconnectIfEmpty() -- Line: 58; upvalues: u9 (ref), u8 (val)
        if u9 ~= nil and #u8 == 0 then
            u9:Disconnect()

            u9 = nil
        end
    end

    return {
        add = function(a1)
            -- Line: 65
            -- upvalues: u8 (val), u9 (ref), stepSignal (val), RunService (upval), clock (val)
            -- types: a1: function
            table.insert(u8, a1)

            if u9 == nil and #u8 ~= 0 then
                u9 = (stepSignal or RunService.PreRender):Connect(function()
                    -- Line: 53
                    -- upvalues: clock (upval), u8 (upval)
                    local v1 = clock()

                    for i, j in table.clone(u8) do
                        j(v1)
                    end
                end)
            end

            local u16 = false

            return function() -- Line: 70; upvalues: u16 (ref), u8 (upval), a1 (val), u9 (upval)
                if u16 then
                    return
                end

                u16 = true
                local v1 = table.find(u8, a1)

                if v1 ~= nil then
                    table.remove(u8, v1)
                end

                if u9 ~= nil and #u8 == 0 then
                    u9:Disconnect()

                    u9 = nil
                end
            end
        end,
        step = function(a1) -- Line: 39; upvalues: clock (val), u8 (val); types: a1: number?
            local v1 = a1 or clock()

            for i, j in table.clone(u8) do
                j(v1)
            end
        end,
        getActiveCount = function() -- Line: 86; upvalues: u8 (val)
            return #u8
        end,
        isConnected = function() -- Line: 89; upvalues: u9 (ref)
            return u9 ~= nil
        end,
    }
end

return {createTicker = createTicker, shared = createTicker()}