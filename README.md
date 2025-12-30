# PowerShell 配置迁移

## 安装步骤

1. 安装 Scoop（包管理器）
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
```

2. 安装工具
```powershell
scoop install starship zoxide
```

3. 复制配置文件
```powershell
# PowerShell Profile
Copy-Item "Microsoft.PowerShell_profile.ps1" $PROFILE -Force

# Starship 配置
New-Item -ItemType Directory -Path "$HOME\.config" -Force
Copy-Item "starship.toml" "$HOME\.config\starship.toml" -Force

# Starship 缓存目录
New-Item -ItemType Directory -Path "$HOME\.starship\cache" -Force
```

4. 重启 PowerShell

## 包含的功能

- Starship prompt（带时间显示）
- Git 别名（延迟加载）
- Linux 风格命令：`ll`, `la`, `rm`
- `Ctrl+U` 清空当前行
- zoxide（z 命令快速跳转）
