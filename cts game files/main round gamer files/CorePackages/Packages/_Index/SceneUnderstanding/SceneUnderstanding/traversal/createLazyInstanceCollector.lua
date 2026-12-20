-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.traversal.createLazyInstanceCollector
-- Decompile time: 5.20 ms

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local DataModelTraversalOptions = require(SceneUnderstanding.options.DataModelTraversalOptions)

return function(a1, a2, a3) -- Line: 9; upvalues: DataModelTraversalOptions (val); types: a1: table, a2: function?
    local u6 = DataModelTraversalOptions.new(a3)
    local u7 = false
    local u8 = {}
    local u9 = 0
    local u10 = {}
    local u11 = nil
    local u12 = {}
    local u13 = {}

    local function getBatchCount() -- Line: 24; upvalues: u12 (val), u6 (val)
        return (math.min(#u12, u6.instanceProcessingLimit))
    end

    local function onAncestryChanged(a1) -- Line: 28; upvalues: u8 (val); types: a1: userdata
        if a1.Parent == nil then
            local v1 = table.find(u8, a1)

            if v1 then
                table.remove(u8, v1)
            end
        end
    end

    local function processStack()
        -- Line: 37
        -- upvalues: u12 (val), u6 (val), a2 (val), u8 (val), u10 (val), onAncestryChanged (val), u9 (ref), u13 (ref)
        -- upvalues: u7 (ref)
        local v1
        local v2 = math.min(#u12, u6.instanceProcessingLimit)

        for i = 1, v2 do
            v1 = table.remove(u12, #u12)

            if v1 then
                if not a2 or a2(v1) then
                    table.insert(u8, v1)
                    table.insert(u10, (v1.AncestryChanged:Connect(onAncestryChanged)))
                end

                for j, k in v1:GetChildren() do
                    table.insert(u12, k)
                end
            end
        end

        u9 = u9 + v2

        for n in u13 do
            task.spawn(function() -- Line: 58; upvalues: n (val), u8 (upval)
                n(u8)
            end)
        end

        if #u12 == 0 then
            u7 = false
            return false
        end

        if not (u6.instanceProcessingLimit <= u9) then
            return false
        end

        u9 = 0

        return true
    end

    local function startProcessingLoop()
        -- Line: 80
        -- upvalues: u7 (ref), u12 (val), u6 (val), processStack (val), u11 (ref)
        if not u7 and math.min(#u12, u6.instanceProcessingLimit) ~= 0 then
            u7 = true
            processStack()

            u11 = task.spawn(function() -- Line: 89; upvalues: u7 (upval), processStack (upval)
                local v1
                task.wait()

                while u7 do
                    v1 = processStack()

                    if u7 and v1 then
                        task.wait()
                    end
                end
            end)
        end
    end

    local function onDescendantAdded(a1)
        -- Line: 102
        -- upvalues: u12 (val), u7 (ref), u6 (val), processStack (val), u11 (ref)
        -- types: a1: userdata
        table.insert(u12, a1)

        if not u7 and not u7 then
            if math.min(#u12, u6.instanceProcessingLimit) == 0 then
                return
            end

            u7 = true
            processStack()

            u11 = task.spawn(function() -- Line: 89; upvalues: u7 (upval), processStack (upval)
                local v1
                task.wait()

                while u7 do
                    v1 = processStack()

                    if u7 and v1 then
                        task.wait()
                    end
                end
            end)
        end
    end

    return {
        setInstancesProcessedPerFrame = function(a1)
            -- Line: 143
            -- upvalues: u6 (val), u7 (ref), u12 (val), processStack (val), u11 (ref)
            -- types: a1: number
            u6.instanceProcessingLimit = math.clamp(a1, 0, (1 / 0))

            if not u7 then
                if math.min(#u12, u6.instanceProcessingLimit) == 0 then
                    return
                end

                u7 = true
                processStack()

                u11 = task.spawn(function() -- Line: 89; upvalues: u7 (upval), processStack (upval)
                    local v1
                    task.wait()

                    while u7 do
                        v1 = processStack()

                        if u7 and v1 then
                            task.wait()
                        end
                    end
                end)
            end
        end,
        listen = function()
            -- Line: 110
            -- upvalues: a1 (val), u10 (val), onDescendantAdded (val), u12 (val), u7 (ref), u6 (val), processStack (val)
            -- upvalues: u11 (ref)
            local v1 = nil
            local v2 = nil

            for i, j in a1, v1, v2 do
                table.insert(u10, (j.DescendantAdded:Connect(onDescendantAdded)))

                for k, n in j:GetChildren() do
                    table.insert(u12, n)
                end
            end

            if not u7 then
                if math.min(#u12, u6.instanceProcessingLimit) == 0 then
                    return
                end

                u7 = true
                processStack()

                u11 = task.spawn(function() -- Line: 89; upvalues: u7 (upval), processStack (upval)
                    local v1
                    task.wait()

                    while u7 do
                        v1 = processStack()

                        if u7 and v1 then
                            task.wait()
                        end
                    end
                end)
            end
        end,
        get = function() -- Line: 148; upvalues: u8 (val)
            return u8
        end,
        destroy = function() -- Line: 129; upvalues: u7 (ref), u10 (val), u13 (ref), u11 (ref)
            u7 = false

            for i, j in u10 do
                j:Disconnect()
            end

            u13 = {}

            if u11 then
                task.cancel(u11)
            end
        end,
        onStepped = function(a1) -- Line: 122; upvalues: u13 (ref); types: a1: function
            u13[a1] = true
            return function() -- Line: 124; upvalues: u13 (upval), a1 (val)
                u13[a1] = nil
            end
        end,
    }
end