local function is_alpine()
  local file = io.open("/etc/os-release", "r")

  if not file then
    return false
  end

  local contents = file:read("*a")
  file:close()

  return contents:match("ID=alpine") ~= nil
end

local alpine = is_alpine()

return {
  { "tokyonight.nvim", enabled = false },
  { "nvim-lspconfig", enabled = false },
  { "mason-lspconfig.nvim", enabled = false },
  {
    "nvim-treesitter/nvim-treesitter",
    enabled = not alpine,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    enabled = not alpine,
  },
  {
    "windwp/nvim-ts-autotag",
    enabled = not alpine,
  },
}
