-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Set
-- Decompile time: 0.74 ms

local Dictionary = require(script.Parent.Dictionary)
return {
    add = require(script.add),
    has = require(script.has),
    intersect = require(script.intersect),
    subtract = require(script.subtract),
    toList = require(script.toList),
    union = require(script.union),
    copy = Dictionary.copy,
}