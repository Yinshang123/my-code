# projects/

放能跑、能讲、有输出的作品。每个项目一个文件夹，标准结构：

```
项目名/
├── README.md          # 做什么、为什么做、怎么跑、结果长什么样
├── requirements.txt
├── main.py            # 或 src/
├── data/              # 输入样例（大文件不进仓库）
└── output/            # 结果截图、报告
```

## 计划

| 状态 | 项目 | 一句话 | 技术 |
|---|---|---|---|
| 🚧 进行中 | `jp-news-radar` | 抓 NHK / Yahoo!ニュース 日文 RSS，用 LLM 分类摘要，存 SQLite，自动生成每日选题日报 | Python · RSS · LLM API · SQLite · GitHub Actions |
| ⬜ 待办 | `douban-analysis` | 把 `practice/` 里的豆瓣爬虫补完整：翻页 10 页、存 CSV、pandas 出评分分布图 | Python · BeautifulSoup · pandas |
| ⬜ 待办 | `labubu-price` | 用替代品理论分析泡泡玛特价格泡沫，数据可视化 | pandas · matplotlib |

> 一个能跑的项目 > 十个练习文件。先把第一个做完。
