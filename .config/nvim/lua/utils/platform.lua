local uname = vim.uv.os_uname()

local sysname = uname.sysname
local release = uname.release:lower()

local is_windows = sysname == "Windows_NT"
local is_linux = sysname == "Linux"
local is_macos = sysname == "Darwin"

local is_wsl = is_linux and (release:find("microsoft", 1, true) ~= nil or release:find("wsl", 1, true) ~= nil)

return {
  sysname = sysname,
  release = release,

  is_windows = is_windows,
  is_linux = is_linux,
  is_macos = is_macos,
  is_wsl = is_wsl,
}
