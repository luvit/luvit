--[[

Copyright 2014 The Luvit Authors. All Rights Reserved.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS-IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

--]]

-- Implements https://www.rfc-editor.org/info/rfc7578/
--[[lit-meta
  name = "luvit/formdata"
  version = "1.0.0"
  license = "Apache 2"
  homepage = "https://github.com/luvit/luvit/blob/master/deps/formdata.lua"
  description = "A JS style form data implem."
  tags = {"luvit", "form", "formdata", "request"}
]]

local core = require("core")
local querystring = require("querystring")

pcall(require, "table.new") -- LuaJIT support

if not table.new and table.create then -- TODO: Maybe add Luau support?
  table.new = table.create
end

local formdata = core.Object:extend()

formdata.boundaryHeader = "----LuvItBoundary"

function formdata:initialize(data, filenames)
  self.data, self.names = data or {}, filenames or {}
end

function formdata:append(k, v, filename)
  local t = self.data[k] or {}

  if not self.data[k] then
    self.data[k] = v
  else
    local t = self.data[k]
    if type(t) ~= "table" then
      self.data[k] = {t, v}
    else
      table.insert(t, v)
    end
  end


  if filename then
    self.names[k] = self.names[k] or {}
    self.names[k][#t] = filename
  end
  return self
end

function formdata:delete(k)
  if type(k) == "table" then
    for _, v in ipairs(k) do
      self.data[v], self.names[v] = nil, nil
    end
  else
    self.data[k], self.names[k] = nil, nil
  end

  return self
end

function formdata:entries()
  local t = {}

  for k in pairs(self.data) do
    table.insert(t, k)
  end

  return t
end

function formdata:get(k)
  local values = self.data[k]
  return type(values) ~= "table" and values or values[1]
end

function formdata:getAll(k)
  local v = self.data[k]
  return type(v) ~= "table" and {v} or v
end

function formdata:has(k)
  return self.data[k] and true
end

function formdata:keys()
  return next, self.data
end

function formdata:set(k, v, filename)
  self.data[k], self.names[k] = tostring(v), filename and {filename}
  return self
end

function formdata:values()
  local i = 0

  return function(self, k)
    local t = self.data
    k = k or next(t)
    local v = 
    -- TODO: Finish this
  end
end


function formdata:genstr(n)
  n = n or 
  local t = table.new(n, 0)

  for i = 1, n do
    local v = math.random(0, 61)
    t[i] = v < 10 and v + 48 or v < 36 and v + 55 or v + 61
  end

  return string.char(table.unpack(t))
end

function formdata:encode(boundary)
  boundary = boundary or "--" .. self.boundaryHeader .. self:genstr() .. "--"

  -- TODO: Finish this
end

function formdata:encodeurl(data)
  return querystring.stringify(data or self.data)
end

function formdata:decode(boundary)
  -- TODO: Finish this

  return self.data
end

function formdata:decodeurl(data)
  self.data = querystring.parse(data)
  return self.data
end

self.meta.__tostring = function(self)
  return self:encode()
end

self.meta.__concat = function(self, v)
  return tostring(self) .. tostring(v)
end

return formdata
