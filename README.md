# 实时数据看板

一个可以通过终端实时更新数据的在线看板。

## 在线访问

https://mars05505.github.io/realtime-dashboard/

## 如何更新数据

在终端运行以下命令：

```powershell
cd C:\Users\MaRs\realtime-dashboard
# 编辑 data.json 文件，修改数据
# 然后推送到 GitHub
```

## 数据格式

编辑 `data.json` 文件即可更新看板数据：

```json
{
  "lastUpdate": "更新时间",
  "stats": [
    {
      "label": "统计项名称",
      "value": "数值",
      "change": "变化（可选）",
      "changeClass": "positive 或 negative（可选）"
    }
  ],
  "table": {
    "headers": ["列标题1", "列标题2"],
    "rows": [
      ["数据1", "数据2"],
      ["数据3", "数据4"]
    ]
  }
}
```

## 自动刷新

看板每 30 秒自动刷新一次数据。
