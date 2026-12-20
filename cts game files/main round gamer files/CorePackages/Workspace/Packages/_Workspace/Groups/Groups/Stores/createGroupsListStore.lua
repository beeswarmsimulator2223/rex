-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Stores.createGroupsListStore
-- Decompile time: 23.48 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local Signals = require(Parent.Signals)
local Cryo = require(Parent.Cryo)

require(Groups.Common.Types)

local GroupsWebApi = require(Groups.Networking.GroupsWebApi)
local u20 = {isLoading = false, loadFailure = false, canCreateGroup = true}

local function translateResultToGroup(a1, a2) -- Line: 38; types: a2: string
    local group = a1.group or {}
    local role = a1.role or {}
    local rank = if not role.rank then 0 else role.rank
    local owner = group.owner
    local v1 = {
        id = if not group.id then 0 else group.id,
        name = group.name,
        memberCount = group.memberCount,
    }
    v1.role = {name = role.name, rank = rank}
    v1.isPrimary = a1.isPrimaryGroup or false
    v1.isOwner = if not owner or not owner.userId then
        false
    else
        tostring(owner.userId) == a2
    v1.groupHasVerifiedBadge = group.hasVerifiedBadge or false
    v1.hasSocialModules = group.hasSocialModules or false
    v1.thumbnail = group.emblemUrl

    return v1
end

local function compareNames(a1, a2) -- Line: 62; types: a1: string, a2: string
    local v1 = string.lower(a1)
    local v2 = string.lower(a2)
    local v3 = string.sub(v1, 1, 1)
    local v4 = string.sub(v2, 1, 1)
    local v5 = false

    if v3 >= "a" then
        v5 = v3 <= "z"
    end

    local v6 = false

    if v4 >= "a" then
        v6 = v4 <= "z"
    end

    if not v5 and v6 then
        return true
    end

    if v5 and not v6 then
        return false
    end

    return v1 < v2
end

local function sortGroups(a1) -- Line: 82; upvalues: compareNames (val); types: a1: table
    local v1 = table.clone(a1)
    table.sort(
        v1,
        function(a1, a2) -- Line: 84; upvalues: compareNames (upval)
            local v1 = a1.isOwner or false
            local v2 = a2.isOwner or false
            local v3 = a1.name or ""
            local v4 = a2.name or ""

            if v1 and v2 then
                return (compareNames(v3, v4))
            end

            if v1 then
                return true
            end

            if v2 then
                return false
            end

            return (compareNames(v3, v4))
        end
    )

    return v1
end

local function getVisibleGroups(a1, a2) -- Line: 107; types: a1: table
    if a2 and a2.groups then
        local v1
        local v2 = {}

        for i, v in ipairs(a1) do
            v2[v.id] = v
        end

        local v3 = {}

        for i2, i3 in ipairs(a2.groups) do
            if i3 and i3.canViewGroup and i3.groupId then
                v1 = tonumber(i3.groupId)

                if v1 and v2[v1] then
                    table.insert(v3, v2[v1])
                end
            end
        end

        return v3
    end

    return {}
end

local function movePrimaryGroupToFront(a1) -- Line: 133; types: a1: table
    local v1 = nil

    for i, v in ipairs(a1) do
        if v.isPrimary then
            v1 = i
            break
        end
    end

    if not v1 then
        return a1
    end

    local v2 = {}
    table.insert(v2, a1[v1])

    for i2, i3 in ipairs(a1) do
        if i2 ~= v1 then
            table.insert(v2, i3)
        end
    end

    return v2
end

local function deriveCanCreateGroup(a1) -- Line: 159
    if not a1 then
        return true
    end

    local groupLimit = a1.groupLimit
    local currentGroupCount = a1.currentGroupCount

    if groupLimit and currentGroupCount then
        return currentGroupCount < groupLimit
    end

    return true
end

local function collectGroupIds(a1) -- Line: 171
    if not a1 then
        return {}
    end

    local v1 = {}

    for i, v in ipairs(a1) do
        if v.group and v.group.id then
            table.insert(v1, v.group.id)
        end
    end

    return v1
end

return function()
    -- Line: 184
    -- upvalues: Signals (val), u20 (val), GroupsWebApi (val), collectGroupIds (val), Cryo (val)
    -- upvalues: translateResultToGroup (val), getVisibleGroups (val), compareNames (val), movePrimaryGroupToFront (val)
    local v1, u4 = Signals.createSignal(u20)
    local u5 = {}
    local u6 = {}

    local function cleanup() -- Line: 190; upvalues: u5 (ref), u6 (ref)
        for i, j in u5 do
            j()
        end

        for k, n in u6 do
            n()
        end

        u5 = {}
        u6 = {}
    end

    return {
        getState = v1,
        fetchGroups = function(a1)
            -- Line: 201
            -- upvalues: cleanup (val), u4 (val), GroupsWebApi (upval), u6 (ref), Signals (upval)
            -- upvalues: collectGroupIds (upval), Cryo (upval), translateResultToGroup (upval), getVisibleGroups (upval)
            -- upvalues: compareNames (upval), movePrimaryGroupToFront (upval), u5 (ref)
            -- types: a1: string
            cleanup()
            u4({isLoading = true, loadFailure = false, canCreateGroup = true})

            local u9, v1 = GroupsWebApi.GetUserGroupsWithRoles(a1)
            local u13, v2 = GroupsWebApi.GetGroupsMetadata()

            table.insert(u6, v1)
            table.insert(u6, v2)

            local u23 = false
            local v3 = Signals.createEffect(function(a1_2)
                -- Line: 220
                -- upvalues: u23 (ref), u9 (val), u4 (upval), collectGroupIds (upval), GroupsWebApi (upval), u6 (upval)
                -- upvalues: Signals (upval), u13 (val), Cryo (upval), translateResultToGroup (upval), a1 (val)
                -- upvalues: getVisibleGroups (upval), compareNames (upval), movePrimaryGroupToFront (upval), u5 (upval)
                if u23 then
                    return
                end

                local v1 = u9(a1_2)

                if v1.status == "Loading" then
                    return
                end

                if v1.status == "Failed" then
                    u23 = true
                    u4({isLoading = false, loadFailure = true, canCreateGroup = true})

                    return
                end

                local data = if not v1.data then
                    {}
                else
                    if not v1.data.data then {} else v1.data.data

                if #data == 0 then
                    u23 = true
                    u4({isLoading = false, loadFailure = false, canCreateGroup = true, groupsList = {}})

                    return
                end

                local v2 = collectGroupIds(data)
                local u30, v3 = GroupsWebApi.GetGroupPolicies(v2)

                table.insert(u6, v3)

                local v4 = Signals.createEffect(function(a1_2)
                    -- Line: 260
                    -- upvalues: u23 (upval), u30 (val), u13 (upval), Cryo (upval), data (val)
                    -- upvalues: translateResultToGroup (upval), a1 (upval), getVisibleGroups (upval)
                    -- upvalues: compareNames (upval), u4 (upval), movePrimaryGroupToFront (upval)
                    local v1, v2, v3

                    if u23 then
                        return
                    end

                    local v4 = u30(a1_2)

                    if v4.status == "Loading" then
                        return
                    end

                    local v5 = u13(a1_2)
                    local data_2 = if v5.status ~= "Success" then nil else v5.data
                    u23 = true
                    local data_3 = if v4.status ~= "Success" then nil else v4.data
                    local v6 = Cryo.List.map(
                        data,
                        function(a1_2) -- Line: 278; upvalues: translateResultToGroup (upval), a1 (upval)
                            return (translateResultToGroup(a1_2, a1))
                        end
                    )
                    local v7 = table.clone(
                        if not data_3 then {} else getVisibleGroups(v6, data_3)
                    )

                    table.sort(
                        v7,
                        function(a1, a2) -- Line: 84; upvalues: compareNames (upval)
                            local v1 = a1.isOwner or false
                            local v2 = a2.isOwner or false
                            local v3 = a1.name or ""
                            local v4 = a2.name or ""

                            if v1 and v2 then
                                return (compareNames(v3, v4))
                            end

                            if v1 then
                                return true
                            end

                            if v2 then
                                return false
                            end

                            return (compareNames(v3, v4))
                        end
                    )

                    if #v7 == 0 then
                        local v8 = u4
                        v3 = {isLoading = false, loadFailure = false, groupsList = {}}

                        if data_2 then
                            local groupLimit = data_2.groupLimit
                            local currentGroupCount_2 = data_2.currentGroupCount
                            v1 = if not groupLimit then
                                true
                            else
                                if not currentGroupCount_2 then true else currentGroupCount_2 < groupLimit
                        else
                            v1 = true
                        end

                        v3.canCreateGroup = v1
                        v8(v3)

                        return
                    end

                    v3 = u4
                    v1 = {
                        isLoading = false,
                        loadFailure = false,
                        groupsList = movePrimaryGroupToFront(v7),
                    }

                    if data_2 then
                        local groupLimit_2 = data_2.groupLimit
                        local currentGroupCount = data_2.currentGroupCount
                        v2 = if not groupLimit_2 then
                            true
                        else
                            if not currentGroupCount then true else currentGroupCount < groupLimit_2
                    else
                        v2 = true
                    end

                    v1.canCreateGroup = v2
                    v3(v1)
                end)
                table.insert(u5, v4)
            end)

            table.insert(u5, v3)
        end,
        reset = function() -- Line: 311; upvalues: cleanup (val), u4 (val), u20 (upval)
            cleanup()
            u4(u20)
        end,
    }
end