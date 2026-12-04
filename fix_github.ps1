# 一键整理 my-code 仓库
# 用法（在仓库根目录打开 PowerShell）：
#   powershell -ExecutionPolicy Bypass -File .\fix_github.ps1
# 如果脚本和仓库不在同一层：
#   powershell -ExecutionPolicy Bypass -File .\fix_github.ps1 -RepoPath "D:\code\my-code" -KitPath "."

[CmdletBinding()]
param(
    [string]$RepoPath = (Get-Location).Path,
    [string]$KitPath  = $PSScriptRoot,
    [switch]$SkipCommit
)

$ErrorActionPreference = 'Stop'

# 旧文件名 → 新文件名（全部放进 practice/）
$map = [ordered]@{
    '2026.10.3练习题'                        = '2026-10-03_练习题.py'
    'container datatypes'                    = 'container_datatypes.py'
    'decorators修饰器'                        = 'decorators_修饰器.py'
    'game1,（随机数字）'                       = 'game1_猜数字.py'
    'game2.（九宫格）'                         = 'game2_九宫格.py'
    'lambda的相关练习题'                       = 'lambda_练习题.py'
    'LBYL和EAFP'                             = 'LBYL和EAFP.py'
    'Random关于随机生成'                       = 'Random_随机生成.py'
    'The Mightt Hash Functin 对于内部程序的编写' = 'hash_function_内部程序编写.py'
    '`python-practice-2026`'                 = 'python_practice_2026.py'
    '关于GIL和·Python的作用域'                 = '关于GIL和Python的作用域.py'
    '关于oop的见解'                            = 'oop_见解.py'
    '关于豆瓣评分系统爬虫（第一项）'              = 'douban_top250_初级.py'
    '关于通用文件处理'                          = '通用文件处理.py'
    '内部运用'                                 = '内部运用.py'
    '提取图片的大致'                            = '图片提取_基础.py'
    '提取训练题“从前有座山”'                     = '提取训练题_从前有座山.py'
    '爬虫练习二，提取名言'                       = '爬虫练习二_提取名言.py'
    '用css简化网络爬虫并储存，名言网站'            = '爬虫_select版_名言网站.py'
    '用正则表达式验证格式'                       = '正则_验证格式.py'
    '第一部分的面试练习部分'                      = '面试练习_第一部分.py'
    '第二部分面试练习'                          = '面试练习_第二部分.py'
    '练习读取修正'                              = '练习_读取修正.py'
    '豆瓣获取任务2，提取全部电影'                 = 'douban_top250_全部电影.py'
}

function Write-Step($msg) { Write-Host "  $msg" -ForegroundColor DarkGray }
function Write-Ok($msg)   { Write-Host "✓ $msg" -ForegroundColor Green }
function Write-Warn2($msg){ Write-Host "! $msg" -ForegroundColor Yellow }

if (-not (Test-Path -LiteralPath $RepoPath)) {
    Write-Host "× 找不到目录：$RepoPath" -ForegroundColor Red
    Write-Host "  先在仓库根目录打开 PowerShell，或加参数 -RepoPath `"你的仓库路径`""
    exit 1
}

Push-Location -LiteralPath $RepoPath
try {
    $isGit = Test-Path -LiteralPath '.git'
    if ($isGit) {
        git config core.quotepath false | Out-Null
        git config core.autocrlf false | Out-Null
        Write-Ok "检测到 git 仓库：$RepoPath"
    } else {
        Write-Warn2 "这里不是 git 仓库，只整理文件，不会提交"
    }

    New-Item -ItemType Directory -Force -Path 'practice' | Out-Null
    New-Item -ItemType Directory -Force -Path 'projects' | Out-Null

    Write-Host "`n[1/4] 整理练习文件 → practice/" -ForegroundColor Cyan
    $moved = 0
    foreach ($old in $map.Keys) {
        if (-not (Test-Path -LiteralPath $old)) { continue }
        $new = Join-Path 'practice' $map[$old]
        if (Test-Path -LiteralPath $new) {
            Write-Warn2 "已存在，跳过：$new"
            continue
        }
        try {
            if ($isGit) { & git mv -- $old $new }
            else        { Move-Item -LiteralPath $old -Destination $new }
            Write-Step "$old  →  practice/$($map[$old])"
            $moved++
        } catch {
            Move-Item -LiteralPath $old -Destination $new
            Write-Step "(未跟踪，改用移动) $old  →  practice/$($map[$old])"
            $moved++
        }
    }
    Write-Ok "整理 $moved 个文件"

    Write-Host "`n[2/4] 写入 README / requirements / .gitignore" -ForegroundColor Cyan
    foreach ($f in @('README.md','requirements.txt','.gitignore')) {
        $src = Join-Path $KitPath $f
        if (Test-Path -LiteralPath $src) {
            Copy-Item -LiteralPath $src -Destination $f -Force
            Write-Step "写入 $f"
        } else {
            Write-Warn2 "缺少 $src"
        }
    }
    $projReadme = Join-Path $KitPath 'projects\README.md'
    if (Test-Path -LiteralPath $projReadme) {
        Copy-Item -LiteralPath $projReadme -Destination 'projects\README.md' -Force
        Write-Step "写入 projects/README.md"
    }

    Write-Host "`n[3/4] 安全检查" -ForegroundColor Cyan
    $cookieHits = Select-String -Path 'practice\*.py' -Pattern 'Cookie' -SimpleMatch -ErrorAction SilentlyContinue
    if ($cookieHits) {
        Write-Warn2 "有文件里出现了 Cookie，请手动删掉那一行："
        foreach ($h in $cookieHits) { Write-Host ("    " + (Split-Path $h.Path -Leaf) + " 第 " + $h.LineNumber + " 行") -ForegroundColor Yellow }
        Write-Host "    → 在 VSCode 里搜 'Cookie'，整行删除（含后面的逗号）" -ForegroundColor Yellow
    } else {
        Write-Ok "没有发现明文的 Cookie"
    }

    Write-Host "`n[4/4] 提交" -ForegroundColor Cyan
    if ($isGit -and -not $SkipCommit) {
        $prevEap = $ErrorActionPreference
        $ErrorActionPreference = 'Continue'
        & git add -A 2>&1 | Out-Null
        $addCode = $LASTEXITCODE
        & git commit -m "整理练习目录，补充 README 与依赖说明" 2>&1 | Out-Null
        $commitCode = $LASTEXITCODE
        $ErrorActionPreference = $prevEap

        if ($addCode -ne 0) { Write-Warn2 "git add 失败，请检查上面的报错" }
        if ($commitCode -ne 0) {
            Write-Warn2 "没有可提交的改动（可能之前已经整理过）"
        } else {
            Write-Ok "已提交"
        }
        Write-Host "`n接下来执行：" -ForegroundColor Cyan
        Write-Host "  git push" -ForegroundColor White
    } elseif ($SkipCommit) {
        Write-Warn2 "已跳过提交（-SkipCommit）"
    }

    Write-Host "`n完成。别忘了 GitHub 网页上还要做两步（脚本改不了）：" -ForegroundColor Cyan
    Write-Host "  1. Settings → Repository name 改成 python-learning-log"
    Write-Host "  2. 把仓库 '-' 里那个百度图片脚本搬到 practice/，然后删掉整个仓库"
}
finally {
    Pop-Location
}
