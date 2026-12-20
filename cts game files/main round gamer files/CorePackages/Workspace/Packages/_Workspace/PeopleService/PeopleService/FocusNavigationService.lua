-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.FocusNavigationService
-- Decompile time: 17.44 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent
local PeopleListStore = require(Parent.PeopleListStore)
local PeopleUtility = require(Parent.PeopleUtility)
local SettingsHubService = require(Parent.Integration.SettingsHubService)

return ((function()
    -- Line: 32
    -- upvalues: SettingsHubService (val), GuiService (val), PeopleListStore (val), PeopleUtility (val)
    local u0 = {}
    local u1 = {}
    local u2 = {}
    local u3 = {}
    local u4 = {}
    local u5 = nil
    local u6 = nil
    local u7 = nil
    local u8 = false

    local function restoreScrollPosition() -- Line: 68; upvalues: u7 (ref), SettingsHubService (upval), u8 (ref)
        if u7 then
            local v1 = SettingsHubService.hubRef()

            if v1 and v1.PageView then
                v1.PageView.CanvasPosition = u7
                u7 = nil
                u8 = false
            end
        end
    end

    local function getFirstPersonButton() -- Line: 79; upvalues: u0 (val), u2 (val)
        local LayoutOrder, v1, v2
        local v3 = nil
        local v4 = (1 / 0)

        for k, v in pairs(u0) do
            if k ~= -1 then
                v1 = u2[k]

                if v1 < v4 then
                    v2 = nil
                    LayoutOrder = (1 / 0)

                    for k2, i in pairs(v) do
                        if i.LayoutOrder and i.LayoutOrder < LayoutOrder then
                            LayoutOrder = i.LayoutOrder
                            v2 = i
                        end
                    end

                    if v2 then
                        v4 = v1
                        v3 = v2
                    end
                end
            end
        end

        return v3
    end

    local function handleSelectionChange()
        -- Line: 112
        -- upvalues: GuiService (upval), u6 (ref), u1 (val), getFirstPersonButton (val), u8 (ref), u7 (ref)
        -- upvalues: SettingsHubService (upval), u4 (val), u3 (val)
        local v1, v2
        local SelectedCoreObject = GuiService.SelectedCoreObject

        if u6 and SelectedCoreObject then
            v1 = u1[u6]
            v2 = u1[SelectedCoreObject]

            if v1 and v1 < 0 and v2 and v2 >= 0 then
                local u11 = getFirstPersonButton()

                if u11 then
                    task.defer(function() -- Line: 123; upvalues: GuiService (upval), u11 (val)
                        GuiService.SelectedCoreObject = u11
                    end)
                end
            end
        end

        if SelectedCoreObject then
            v1 = u1[SelectedCoreObject]

            if v1 then
                if u8 and u7 then
                    if u7 then
                        v2 = SettingsHubService.hubRef()

                        if v2 and v2.PageView then
                            v2.PageView.CanvasPosition = u7
                            u7 = nil
                            u8 = false
                        end
                    end

                    return
                end

                v2 = u4[v1]

                if not v2 then
                    local u35 = u3[v1]

                    if u35 then
                        local u38 = SettingsHubService.hubRef()

                        if u38 then
                            task.defer(function() -- Line: 148; upvalues: u38 (val), u35 (val)
                                u38:ScrollToFrame(u35, true)
                            end)
                        end
                    end
                else
                    v2()
                end
            end
        end

        u6 = SelectedCoreObject
    end

    local function initializeSelectionListener()
        -- Line: 160
        -- upvalues: u5 (ref), GuiService (upval), handleSelectionChange (val)
        if not u5 then
            u5 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(handleSelectionChange)
        end
    end

    local function disconnectSelectionListener() -- Line: 167; upvalues: u5 (ref)
        if u5 then
            u5:Disconnect()

            u5 = nil
        end
    end

    local function getFocusedPersonInfo() -- Line: 214; upvalues: GuiService (upval), u1 (val)
        local SelectedCoreObject = GuiService.SelectedCoreObject

        if SelectedCoreObject then
            local v1 = u1[SelectedCoreObject]
            local Name = SelectedCoreObject.Name

            if v1 and Name then
                return v1, Name
            end
        end

        return nil, nil
    end

    local function findButtonForUser(a1, a2) -- Line: 230; upvalues: u0 (val); types: a1: number, a2: string
        local v1 = u0[a1]

        if not v1 then
            return nil
        end

        local v2 = v1[a2]

        if v2 then
            return v2
        end

        local v3 = nil

        for k, v in pairs(v1) do
            if not v3 or v.LayoutOrder < v3.LayoutOrder then
                v3 = v
            end
        end

        return v3
    end

    local function findNearestPerson(a1, a2) -- Line: 252; upvalues: u2 (val); types: a1: number, a2: table
        if #a2 == 0 then
            return nil
        end

        local v1 = u2[a1]

        if not v1 then
            return a2[1].UserId
        end

        if a2[v1] then
            return a2[v1].UserId
        end

        if v1 > 1 and a2[v1 - 1] then
            return a2[v1 - 1].UserId
        end

        return a2[1].UserId
    end

    return {
        registerButtonRow = function(a1, a2, a3)
            -- Line: 174
            -- upvalues: u0 (val), u2 (val), u1 (val), u5 (ref), GuiService (upval), handleSelectionChange (val)
            -- types: a1: number, a2: table, a3: number
            local Name

            if not u0[a1] then
                u0[a1] = {}
            end

            u2[a1] = a3

            for i, v in ipairs(a2) do
                Name = v.Name
                u0[a1][Name] = v
                u1[v] = a1
            end

            if not u5 then
                u5 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(handleSelectionChange)
            end
        end,
        unregisterButtonRow = function(a1) -- Line: 193; upvalues: u0 (val), u1 (val), u2 (val), u4 (val), u5 (ref); types: a1: number
            local v1 = u0[a1]

            if v1 then
                for k, v in pairs(v1) do
                    u1[v] = nil
                end
            end

            u0[a1] = nil
            u2[a1] = nil
            u4[a1] = nil

            if not next(u0) and u5 then
                u5:Disconnect()

                u5 = nil
            end
        end,
        registerFrame = function(a1, a2) -- Line: 45; upvalues: u3 (val); types: a1: userdata, a2: number
            u3[a2] = a1
        end,
        unregisterFrame = function(a1) -- Line: 49; upvalues: u3 (val); types: a1: number
            u3[a1] = nil
        end,
        registerScrollCallback = function(a1, a2) -- Line: 53; upvalues: u4 (val); types: a1: number, a2: function
            u4[a1] = a2
        end,
        unregisterScrollCallback = function(a1) -- Line: 57; upvalues: u4 (val); types: a1: number
            u4[a1] = nil
        end,
        handlePersonRemoved = function(a1)
            -- Line: 274
            -- upvalues: PeopleListStore (upval), GuiService (upval), u1 (val), u2 (val), u0 (val)
            -- upvalues: findButtonForUser (val)
            -- types: a1: number
            local v1, v2, v3
            local v4 = PeopleListStore.people(false)

            for i, v in ipairs(v4) do
                if v.UserId == a1 then
                    return
                end
            end

            local SelectedCoreObject = GuiService.SelectedCoreObject

            if not SelectedCoreObject then
                v1 = nil
                v2 = nil
            else
                v3 = u1[SelectedCoreObject]
                local Name = SelectedCoreObject.Name

                if not v3 or not Name then
                    v1 = nil
                    v2 = nil
                else
                    v1 = v3
                    v2 = Name
                end
            end

            if v1 == a1 and v2 then
                local UserId

                if #v4 ~= 0 then
                    v3 = u2[a1]
                    UserId = if v3 then
                        if not v4[v3] then
                            if not (v3 > 1) then
                                v4[1].UserId
                            else
                                if not v4[v3 - 1] then
                                    v4[1].UserId
                                else
                                    v4[v3 - 1].UserId
                        else
                            v4[v3].UserId
                    else
                        v4[1].UserId
                else
                    UserId = nil
                end

                if UserId and u0[UserId] then
                    local u60 = findButtonForUser(UserId, v2)

                    if u60 then
                        task.defer(function() -- Line: 291; upvalues: GuiService (upval), u60 (val)
                            GuiService.SelectedCoreObject = u60
                        end)
                        return
                    end
                end

                for k, i2 in pairs(u0) do
                    if k ~= a1 then
                        local u81 = findButtonForUser(k, v2)

                        if u81 then
                            task.defer(function() -- Line: 303; upvalues: GuiService (upval), u81 (val)
                                GuiService.SelectedCoreObject = u81
                            end)
                            return
                        end
                    end
                end
            end
        end,
        hasSelectablePlatformButton = function(a1) -- Line: 312; upvalues: PeopleListStore (upval), PeopleUtility (upval); types: a1: number?
            if not a1 then
                return false
            end

            local v1 = PeopleListStore.getPlatformName(a1)
            local v2 = PeopleListStore.getPlatformProfileId(a1)
            local v3 = v1(false)
            local v4 = v2(false)
            local v5 = false

            if type(v3) == "string" then
                v5 = 0 < (string.len(v3))
            end

            local v6 = PeopleUtility.canShowPlatformProfile(v4 or "")

            return v5 and v6
        end,
        saveScrollPosition = function() -- Line: 61; upvalues: SettingsHubService (upval), u7 (ref)
            local v1 = SettingsHubService.hubRef()

            if v1 and v1.PageView then
                u7 = v1.PageView.CanvasPosition
            end
        end,
        setBlockingModalRestoreMode = function(a1) -- Line: 330; upvalues: u8 (ref); types: a1: boolean
            u8 = a1
        end,
        getFirstPersonButton = getFirstPersonButton,
    }
end)())