-- Script path: game:GetService("CorePackages").Packages._Index.GenericPagination.GenericPagination.Paginator
-- Decompile time: 2.81 ms

local dependencies = require(script.Parent.dependencies)
local t = dependencies.t
local LinkedList = dependencies.LinkedList
local Promise = dependencies.Promise
local u8 = {_isFetching = false}
u8.__index = u8
local u14 = t.strictInterface({pageSize = t.number, fetchWithCursor = t.callback, fetchInit = t.callback})

function u8.new(a1) -- Line: 23; upvalues: u14 (val), u8 (val)
    assert((u14(a1)))

    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = v
    end

    setmetatable(v1, u8)
    v1:_init()

    return v1
end

function u8:_init() -- Line: 35; upvalues: LinkedList (val)
    self._isFetching = true
    return (self.fetchInit()):andThen(function(a1, a2) -- Line: 38; upvalues: self (val), LinkedList (upval)
        self.llRoot = LinkedList.createNode()
        self.llIndex = self.llRoot

        self.llIndex:CreatePrevious(a1)
        self.llIndex:CreateNext(a2)

        self._isFetching = false
    end)
end

function u8.getCurrent(a1) -- Line: 47
    return a1.llIndex.value or {}
end

function u8.getNext(a1) -- Line: 51; upvalues: Promise (val)
    if a1._isFetching then
        return Promise.reject("Paginator is currently busy. Please wait.")
    end

    local v1 = a1.llIndex.next.value or ""

    if v1 == "" then
        return Promise.reject("Next cursor is invalid")
    end

    a1.llIndex = a1.llIndex.next
    a1._isFetching = true

    return (a1.fetchWithCursor(v1)):andThen(function(a1_2, a2) -- Line: 65; upvalues: a1 (val)
        a1.llIndex.previous.value = a1_2

        if not a1.llIndex.next then
            a1.llIndex:CreateNext(a2)
        else
            a1.llIndex.next.value = a2
        end

        a1._isFetching = false
    end)
end

function u8.getPrevious(a1) -- Line: 76; upvalues: Promise (val)
    if a1._isFetching then
        return Promise.reject("Paginator is currently busy. Please wait.")
    end

    local v1 = a1.llIndex.previous.value or ""

    if v1 == "" then
        return Promise.reject("Previous cursor is invalid")
    end

    a1.llIndex = a1.llIndex.previous
    a1._isFetching = true

    return (a1.fetchWithCursor(v1, true)):andThen(function(a1_2, a2) -- Line: 90; upvalues: a1 (val)
        a1.llIndex.next.value = a2

        if not a1.llIndex.previous then
            a1.llIndex:CreatePrevious(a1_2)
        else
            a1.llIndex.previous.value = a1_2
        end

        a1._isFetching = false
    end)
end

function u8.isFetching(a1) -- Line: 101
    return a1._isFetching
end

return u8