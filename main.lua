-- This code is written by BSDC 

local ffi = require "ffi"

ffi.cdef[[
    float calculate_battery(float current, float max)
]]

local engine = ffi.load("./libengine.so")

-- 현재 배터리
-- current battery level
print("Input here ur current battery level: ")
local cur = io.read("*n")
-- 최대 배터리
-- max battery level
print("Input here ur max battery level: ")
local max = io.read("*n")

print("--- after all done, now start the engine ---")
local res = engine.calculate_battery(cur, max)
local result = math.ceil(res)
print("Your battery percentage is: " .. result .. "%")
print("--- engine stopped ---")