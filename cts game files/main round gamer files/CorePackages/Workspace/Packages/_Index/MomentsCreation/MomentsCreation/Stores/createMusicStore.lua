-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Stores.createMusicStore
-- Decompile time: 9.46 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Signals = require(Parent.Signals)
local createMusicSource = require(MomentsCreation.Stores.createMusicSource)
local GetFFlagMomentsCreationMusicSearchStateFix = require(MomentsCreation.Flags.GetFFlagMomentsCreationMusicSearchStateFix)

require(MomentsCreation.Types.Music)

local createSignal = Signals.createSignal
local createComputed = Signals.createComputed

return function(a1)
    -- Line: 57
    -- upvalues: createMusicSource (val), createSignal (val), createComputed (val)
    -- upvalues: GetFFlagMomentsCreationMusicSearchStateFix (val)
    local u3 = a1

    if not u3 then
        u3 = createMusicSource()
    end

    local u6, u7 = createSignal({})
    local u10, u11 = createSignal({})
    local idle_2, idle = createSignal("idle")
    local u18, u19 = createSignal(false)
    local u22, u23 = createSignal(false)
    local u24 = 0
    local u25 = {}
    local u26 = ""
    local u27 = nil
    local u28 = nil
    local v1 = createComputed(function(a1) -- Line: 78; upvalues: u6 (val), u10 (val)
        local v1
        local v2 = u6(a1)
        local v3 = {}

        for i, j in u10(a1) do
            v1 = v2[j]

            if v1 ~= nil then
                table.insert(v3, v1)
            end
        end

        return v3
    end)

    local function mergeInfo(a1) -- Line: 90; upvalues: u6 (val), u7 (val); types: a1: table
        if #a1 == 0 then
            return
        end

        local v1 = table.clone(u6(false))

        for i, j in a1 do
            v1[j.AssetId] = j
        end

        u7(v1)
    end

    local function extractIds(a1) -- Line: 101; types: a1: table
        local v1 = {}

        for i, j in a1 do
            table.insert(v1, j.AssetId)
        end

        return v1
    end

    local function setCursor(a1) -- Line: 109; upvalues: u28 (ref), u19 (val), u23 (val)
        u28 = a1
        local v1 = false

        if a1 ~= nil then
            v1 = not a1.isFinished()
        end

        u19(v1)
        u23(false)
    end

    local function search(a1, a2)
        -- Line: 115
        -- upvalues: u26 (ref), u27 (ref), u28 (ref), u19 (val), u23 (val)
        -- upvalues: GetFFlagMomentsCreationMusicSearchStateFix (upval), u3 (val), u6 (val), u7 (val), u11 (val)
        -- upvalues: u24 (ref), idle (val)
        -- types: a1: string, a2: number?
        u26 = a1
        u27 = a2
        u28 = nil

        u19(false)
        u23(false)

        if not GetFFlagMomentsCreationMusicSearchStateFix() then
            task.spawn(function()
                -- Line: 120
                -- upvalues: u3 (upval), a1 (val), a2 (val), u6 (upval), u7 (upval), u11 (upval), u28 (upval)
                -- upvalues: u19 (upval), u23 (upval)
                local v1
                local success, err, v2 = pcall(u3.searchMusic, a1, a2 or 30)

                if not success then
                    return
                end

                if #err ~= 0 then
                    v1 = table.clone(u6(false))

                    for i, j in err do
                        v1[j.AssetId] = j
                    end

                    u7(v1)
                end

                v1 = u11
                local v3 = {}

                for k, n in err do
                    table.insert(v3, n.AssetId)
                end

                v1(v3)

                u28 = v2
                v1 = u19
                v3 = false

                if v2 ~= nil then
                    v3 = not v2.isFinished()
                end

                v1(v3)
                u23(false)
            end)
            return
        end

        u24 = u24 + 1
        local u16 = u24

        idle("loading")
        u11({})

        task.spawn(function()
            -- Line: 140
            -- upvalues: u3 (upval), a1 (val), a2 (val), u16 (val), u24 (upval), idle (upval), u6 (upval), u7 (upval)
            -- upvalues: u11 (upval), u28 (upval), u19 (upval), u23 (upval)
            local v1
            local success, err, v2 = pcall(u3.searchMusic, a1, a2 or 30)

            if u16 ~= u24 then
                return
            end

            if not success then
                idle("error")
                return
            end

            if #err ~= 0 then
                v1 = table.clone(u6(false))

                for i, j in err do
                    v1[j.AssetId] = j
                end

                u7(v1)
            end

            v1 = u11
            local v3 = {}

            for k, n in err do
                table.insert(v3, n.AssetId)
            end

            v1(v3)

            u28 = v2
            v1 = u19
            v3 = false

            if v2 ~= nil then
                v3 = not v2.isFinished()
            end

            v1(v3)
            u23(false)
            idle("success")
        end)
    end

    return {
        getInfoMap = u6,
        getResults = v1,
        getSearchStatus = idle_2,
        search = search,
        retry = function() -- Line: 184; upvalues: search (val), u26 (ref), u27 (ref)
            search(u26, u27)
        end,
        getHasMore = u18,
        getIsLoadingMore = u22,
        loadMore = function()
            -- Line: 200
            -- upvalues: u28 (ref), u18 (val), u22 (val), u23 (val), u19 (val), u6 (val), u7 (val), u10 (val), u11 (val)
            local u0 = u28

            if u0 ~= nil and u18(false) and not u22(false) then
                u23(true)

                task.spawn(function()
                    -- Line: 206
                    -- upvalues: u0 (val), u28 (upval), u19 (upval), u23 (upval), u6 (upval), u7 (upval), u10 (upval)
                    -- upvalues: u11 (upval)
                    local v1
                    local success, err = pcall(u0.nextPage)

                    if u28 ~= u0 then
                        return
                    end

                    if not success then
                        u28 = nil
                        u19(false)
                        u23(false)

                        return
                    end

                    if #err ~= 0 then
                        v1 = table.clone(u6(false))

                        for i, j in err do
                            v1[j.AssetId] = j
                        end

                        u7(v1)
                    end

                    v1 = table.clone(u10(false))
                    local v2 = {}

                    for k, n in v1 do
                        v2[n] = true
                    end

                    for m, i5 in err do
                        if not v2[i5.AssetId] then
                            v2[i5.AssetId] = true
                            table.insert(v1, i5.AssetId)
                        end
                    end

                    u11(v1)

                    u28 = u0
                    local v3 = u19
                    local v4 = false

                    if u0 ~= nil then
                        v4 = not u0.isFinished()
                    end

                    v3(v4)
                    u23(false)
                end)
            end
        end,
        fetchInfo = function(a1)
            -- Line: 157
            -- upvalues: u6 (val), GetFFlagMomentsCreationMusicSearchStateFix (upval), u25 (val), u3 (val), u7 (val)
            -- types: a1: number
            if u6(false)[a1] ~= nil then
                return
            end

            if not GetFFlagMomentsCreationMusicSearchStateFix() then
                task.spawn(function() -- Line: 176; upvalues: u3 (upval), a1 (val), u6 (upval), u7 (upval)
                    local v1 = {a1}
                    local success, err = pcall(u3.getMetadata, v1)

                    if success then
                        if #err == 0 then
                            return
                        end

                        v1 = table.clone(u6(false))

                        for i, j in err do
                            v1[j.AssetId] = j
                        end

                        u7(v1)
                    end
                end)
                return
            end

            if u25[a1] then
                return
            end

            u25[a1] = true
            task.spawn(function() -- Line: 167; upvalues: u3 (upval), a1 (val), u25 (upval), u6 (upval), u7 (upval)
                local v1 = {a1}
                local success, err = pcall(u3.getMetadata, v1)
                u25[a1] = nil

                if success then
                    if #err == 0 then
                        return
                    end

                    v1 = table.clone(u6(false))

                    for i, j in err do
                        v1[j.AssetId] = j
                    end

                    u7(v1)
                end
            end)
        end,
        fetchLandingMusic = function(a1) -- Line: 188; upvalues: u3 (val), u6 (val), u7 (val); types: a1: number
            local success, err = pcall(function() -- Line: 189; upvalues: u3 (upval), a1 (val)
                return (u3.searchMusic("", a1))
            end)

            if not success then
                return {}
            end

            if #err == 0 then
                return err
            end

            local v1 = table.clone(u6(false))

            for i, j in err do
                v1[j.AssetId] = j
            end

            u7(v1)

            return err
        end,
    }
end