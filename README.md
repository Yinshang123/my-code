# 学习与项目记录

日语专业 + 会计双学位在读，2028 届。自学 Python / SQL 约五个月，方向是**把日语内容、数据和 AI 工具接在一起**。

## 这个仓库里有什么

| 目录 | 内容 |
|---|---|
| `practice/` | 2026 年 8 月至今的 Python 练习，按学习顺序排列：语法 → 数据容器 → 函数与装饰器 → 面向对象 → 异常与文件 → 正则 → 爬虫 |
| `projects/` | 能跑、能讲、有输出的作品（进行中） |

## practice 索引

| 文件 | 内容 |
|---|---|
| `container_datatypes.py` | 列表 / 元组 / 字典 / 集合的基本操作 |
| `lambda_练习题.py` | lambda 与排序、filter/map 的配合 |
| `decorators_修饰器.py` | 装饰器的写法与用途 |
| `oop_见解.py` | 类、实例、`__init__`、方法绑定的理解 |
| `关于GIL和Python的作用域.py` | GIL 与 LEGB 作用域规则 |
| `LBYL和EAFP.py` | 两种错误处理风格的对比 |
| `hash_function_内部程序编写.py` | 哈希函数与内置实现 |
| `正则_验证格式.py` | 用 re 做格式校验 |
| `通用文件处理.py` | 文件读写与编码处理 |
| `练习_读取修正.py` | 读取与修正练习 |
| `图片提取_基础.py` | 用 requests 下载图片的基础流程 |
| `爬虫练习二_提取名言.py` | BeautifulSoup 基础提取 |
| `爬虫_select版_名言网站.py` | 用 `select` / `select_one` 简化选择器，结果存 CSV |
| `douban_top250_初级.py` | 豆瓣 Top250 单页抓取（请求头与解析） |
| `douban_top250_全部电影.py` | 豆瓣电影列表抓取与字段提取 |
| `game1_猜数字.py` / `game2_九宫格.py` | 两个小游戏练习 |
| `Random_随机生成.py` | random 模块练习 |
| `面试练习_第一部分.py` / `面试练习_第二部分.py` | Python 常见面试题的代码整理 |
| `2026-10-03_练习题.py` / `python_practice_2026.py` / `内部运用.py` / `提取训练题_从前有座山.py` | 日常练习与小题 |

## 怎么跑

```bash
pip install -r requirements.txt
python practice/爬虫_select版_名言网站.py
```

环境：Python 3.11 / Windows 11 / VSCode

## 说明

- `practice/` 保留了当时的注释和思考，没有为了好看而重写——这些是我真实的学习轨迹。
- 爬虫只抓公开数据，遵守 robots.txt，控制请求频率，不用于商业用途。
- `projects/` 见 [projects/README.md](projects/README.md)。
