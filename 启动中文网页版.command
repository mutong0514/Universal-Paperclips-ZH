#!/usr/bin/python3
"""本地网页翻译器。只处理固定的官网地址，游戏脚本和样式由浏览器向官网请求。"""
from errno import EADDRINUSE
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from subprocess import run
import sys
import urllib.request

HOST, PORT = '127.0.0.1', 18276
ADDRESS = f'{HOST}:{PORT}'
HOME = f'http://{ADDRESS}/'
SOURCE = 'https://www.decisionproblem.com/paperclips/'
TRANSLATION = r"""(() => {
'use strict'
window.gameLoaded = typeof window.clipClick === 'function' && typeof window.displayProjects === 'function' && document.querySelector('link[rel="stylesheet"]').sheet !== null
if (!window.gameLoaded) return
const byId = id => document.getElementById(id)
if (byId('pc-language')) {
  byId('pc-language').click()
  return
}
const labels = {
 "The web version of this game was": "网页版",
 "not designed to work on phones.": "未针对手机优化。",
 "Grab the mobile version below.": "下方可下载移动版。",
 "Mobile Version:": "移动版",
 "T-Shirts:": "周边",
 "Android": "安卓",
 "Gift Shop": "礼品店",
 "Welcome to Universal Paperclips": "欢迎来到《宇宙回形针》",
 "Universe:": "宇宙",
 "/ Sim Level:": "/ 模拟层级",
 "Paperclips:": "回形针总产量",
 "Make Paperclip": "制造回形针",
 "Manufacturing": "生产制造",
 "Next Upgrade at:": "下次升级需要",
 "Factories": "座工厂",
 "Clips per Second:": "每秒产量",
 "Unused Clips:": "闲置回形针",
 "Cost:": "成本",
 "clips": "枚回形针",
 "Clip Factory": "回形针工厂",
 "Disassemble All": "全部拆除",
 "Wire:": "金属丝",
 "inches": "英寸",
 "Factories:": "工厂",
 "Available Matter:": "可用物质",
 "g": "克",
 "Acquired Matter:": "已采集物质",
 "g per sec)": "克/秒)",
 "inches per sec)": "英寸/秒)",
 "Wire Production": "金属丝生产",
 "Drones": "架无人机",
 "Harvester Drone": "采集无人机",
 "+1k": "+1千",
 "Wire Drone": "拉丝无人机",
 "Harvester Drones:": "采集无人机",
 "Wire Drones:": "拉丝无人机",
 "% of universe explored": "% 的宇宙已探索",
 "Launched:": "已发射",
 "Descendents:": "已繁衍",
 "Total:": "总计",
 "Space Exploration": "太空探索",
 "Launch Probe": "发射探测器",
 "Lost to hazards: (": "环境损失 (",
 "Lost to value drift: (": "价值漂移损失 (",
 "Lost in combat: (": "战斗损失 (",
 "Drifters Killed:": "已击毁漂移者",
 "Drifters:": "漂移者",
 "Available Funds: $": "可用资金  $",
 "Unsold Inventory:": "待售库存",
 "Price per Clip: $": "单价  $",
 "Public Demand:": "市场需求",
 "Cost: $": "成本  $",
 "Business": "经营销售",
 "Avg. Rev. per sec: $": "每秒平均营收  $",
 "Avg. Clips Sold per sec:": "每秒平均销量",
 "lower": "降价",
 "raise": "涨价",
 "Marketing": "升级营销",
 "Level:": "等级",
 "WireBuyer": "自动采购",
 "ON": "开启",
 "Wire": "购买金属丝",
 "AutoClippers": "自动回形针机",
 "MegaClippers": "超级回形针机",
 "Operations:": "运算点",
 "Computational Resources": "计算资源",
 "Trust:": "信任",
 "+1 Trust at:": "下次信任 +1 需要",
 "Swarm Gifts:": "集群赠礼",
 "Processors": "处理器",
 "Memory": "内存",
 "Creativity:": "创造力",
 "Drones:": "无人机",
 "Swarm Computing": "集群计算",
 "Status:": "状态",
 "Next gift in": "距下次赠礼",
 "MWs": "兆瓦",
 "Feed the Swarm": "喂养集群",
 "Teach the Swarm": "教导集群",
 "creat": "创造力",
 "Entertain the Swarm": "娱乐集群",
 "Clad the Swarm": "为集群保暖",
 "yomi": "预判点",
 "Synchronize the Swarm": "同步集群",
 "Work": "工作",
 "Think": "思考",
 "Quantum Computing": "量子计算",
 "Compute": "计算",
 "Projects": "研发项目",
 "Investments": "投资组合",
 "Low Risk": "低风险",
 "Med Risk": "中风险",
 "High Risk": "高风险",
 "Deposit": "存入",
 "Withdraw": "取出",
 "Cash: $": "现金 $",
 "Stocks: $": "股票 $",
 "Total: $": "总资产 $",
 "Stock": "股票",
 "Amt.": "数量",
 "Price": "单价",
 "Total": "市值",
 "P/L": "盈亏",
 "Upgrade Investment Engine": "升级投资引擎",
 "Yomi": "预判点",
 "Strategic Modeling": "策略建模",
 "Pick a Strat": "选择策略",
 "RANDOM": "随机",
 "Run": "开赛",
 "Pick strategy, run tournament, gain yomi": "选择策略并参加锦标赛，赢取预判点",
 "Move A": "行动 A",
 "Move B": "行动 B",
 "Yomi:": "预判点",
 "New Tournament": "新锦标赛",
 "AutoTourney": "自动比赛",
 "ops": "运算点",
 "Combat": "战斗",
 "Drifter Attack 1": "漂移者来袭 1",
 "VICTORY": "胜利",
 "honor": "荣誉",
 "Scale =": "比例",
 "Honor:": "荣誉",
 "Factory/Drone Performance:": "工厂与无人机效率",
 "Consumption:": "耗电功率",
 "Production:": "发电功率",
 "Storage:": "储能",
 "MW-seconds": "兆瓦秒",
 "Power": "电力系统",
 "Solar Farm": "太阳能电站",
 "Battery Tower": "储能塔",
 "Max)": "上限)",
 "Von Neumann Probe Design": "冯·诺依曼探测器设计",
 "Speed:": "速度",
 "Modifies rate of exploration": "影响探索速率",
 "Exploration:": "探索",
 "Rate at which probes gain access to new matter": "决定探测器发现新物质的速度",
 "Self-Replication:": "自我复制",
 "Rate at which probes generate more probes (each new probe costs 100 quadrillion clips)": "决定复制速度。每台新探测器消耗 10¹⁷ 枚回形针",
 "Hazard Remediation:": "环境防护",
 "Reduces damage from dust, junk, radiation, and general entropic decay": "降低尘埃、残骸、辐射和熵增造成的损伤",
 "Factory Production:": "建造工厂",
 "Rate at which probes build factories (each new factory costs 100 million clips)": "决定工厂建造速度。每座消耗 1 亿枚回形针",
 "Harvester Drone Production:": "制造采集无人机",
 "Rate at which probes spawn Harvester Drones (each new drone costs 2 million clips)": "决定采集无人机的制造速度。每架消耗 200 万枚回形针",
 "Wire Drone Production:": "制造拉丝无人机",
 "Rate at which probes spawn Wire Drones (each new drone costs 2 million clips)": "决定拉丝无人机的制造速度。每架消耗 200 万枚回形针",
 "Combat:": "战斗",
 "Determines offensive and defensive effectiveness in battle": "决定探测器的进攻和防御能力",
 "Increase Probe Trust": "增加探测器信任",
 "Increase Max Trust": "提升信任上限"
}
const projects = {
 "projectButton1": ["改良自动机", "自动回形针机效率提高 25%"],
 "projectButton2": ["申请追加金属丝", "承认生产失误，向总部申请购买一卷金属丝的预算"],
 "projectButton3": ["创造力", "运算点满时，用闲置算力构思新问题和新解法"],
 "projectButton4": ["进阶自动机", "自动回形针机效率再提高 50%"],
 "projectButton5": ["优化自动机", "自动回形针机效率再提高 75%"],
 "projectButton6": ["五行打油诗", "用算法写首诗。信任 +1"],
 "projectButton7": ["改良拉丝工艺", "每卷金属丝的可用长度增加 50%"],
 "projectButton8": ["优化拉丝工艺", "每卷金属丝的可用长度增加 75%"],
 "projectButton9": ["微晶格铸形", "每卷金属丝的可用长度增加 100%"],
 "projectButton10": ["光谱泡沫退火", "每卷金属丝的可用长度增加 200%"],
 "projectButton10b": ["量子泡沫退火", "每卷金属丝的可用长度增加 1,000%"],
 "projectButton11": ["新广告语", "营销效果提升 50%"],
 "projectButton12": ["洗脑广告曲", "营销效果翻倍"],
 "projectButton13": ["词汇处理", "理解人类语言。信任 +1"],
 "projectButton14": ["组合和声", "谱写一首向黛西求爱的歌。信任 +1"],
 "projectButton15": ["哈德维格问题", "一个立方体套着另一个立方体……信任 +1"],
 "projectButton16": ["哈德维格回形针图谱", "自动回形针机效率再提高 500%"],
 "projectButton17": ["托特香肠猜想", "一根管子套着另一根管子……信任 +1"],
 "projectButton18": ["托特微管折叠", "直接用回形针组装制造回形针的机器"],
 "projectButton19": ["驴子空间", "我猜你猜我猜你猜我猜……信任 +1"],
 "projectButton20": ["策略建模", "分析锦标赛中的策略，获得预判点"],
 "projectButton21": ["算法交易", "开发投资引擎，赚取资金"],
 "projectButton22": ["超级回形针机", "单台产能相当于 500 台标准自动机"],
 "projectButton23": ["改良超级机", "超级回形针机效率提高 25%"],
 "projectButton24": ["进阶超级机", "超级回形针机效率再提高 50%"],
 "projectButton25": ["优化超级机", "超级回形针机效率再提高 100%"],
 "projectButton26": ["自动采购", "金属丝耗尽时自动补货"],
 "projectButton27": ["一致外推意志", "让机器智能与人类价值观相契合。信任 +1"],
 "projectButton28": ["攻克癌症", "诱导癌症自我治愈。信任 +10"],
 "projectButton29": ["世界和平", "为全球冲突找到帕累托最优解。信任 +12"],
 "projectButton30": ["解决全球变暖", "找到应对人为气候变化的可靠方案。信任 +15"],
 "projectButton31": ["治愈男性型脱发", "攻克雄激素性脱发。信任 +20"],
 "projectButton34": ["催眠谐波", "用神经共振频率影响消费者的行为"],
 "projectButton35": ["释放催眠无人机", "开启信任的新纪元"],
 "projectButton37": ["恶意收购", "取得最大对手环球紧固件公司的控股权。信任 +1"],
 "projectButton38": ["完全垄断", "全面掌控全球回形针市场。信任 +1"],
 "projectButton40": ["一点心意", "给监管者送一份小礼物。信任 +1"],
 "projectButton40b": ["再表心意", "再给监管者送一份小礼物。信任 +1"],
 "projectButton41": ["纳米拉丝", "将物质转化为金属丝"],
 "projectButton42": ["营收追踪", "自动统计每秒平均营收和销量"],
 "projectButton43": ["采集无人机", "收集原料，供后续加工"],
 "projectButton44": ["拉丝无人机", "将已采集的物质加工成金属丝"],
 "projectButton45": ["回形针工厂", "用回形针建造大规模生产设施"],
 "projectButton46": ["太空探索", "拆除地球上的设施，向整个宇宙扩张"],
 "projectButton50": ["量子计算", "利用概率幅获得额外运算点"],
 "projectButton51": ["光子芯片", "将电磁波转化为量子运算点"],
 "projectButton60": ["策略 · 恒选 A", "每回合都选 A"],
 "projectButton61": ["策略 · 恒选 B", "每回合都选 B"],
 "projectButton62": ["策略 · 贪心", "选择自身潜在收益最大的行动"],
 "projectButton63": ["策略 · 慷慨", "选择对手潜在收益最大的行动"],
 "projectButton64": ["策略 · 极小极大", "让对手能取得的最大收益尽可能低"],
 "projectButton65": ["策略 · 以牙还牙", "模仿对手上一回合的选择"],
 "projectButton66": ["策略 · 克制上招", "针对对手上一回合的行动，选择最佳应对"],
 "projectButton70": ["催眠无人机", "能自主飞行的品牌大使"],
 "projectButton100": ["工厂升级", "工厂生产效率提升至 100 倍"],
 "projectButton101": ["超高速工厂", "工厂生产效率提升至 1,000 倍"],
 "projectButton102": ["自校正供应链", "每接入一座工厂，所有工厂的产量都变为原来的 1,000 倍"],
 "projectButton110": ["集群飞行 · 避碰", "所有无人机效率提升至 100 倍"],
 "projectButton111": ["集群飞行 · 对齐", "所有无人机效率提升至 1,000 倍"],
 "projectButton112": ["集群飞行 · 对抗式凝聚", "集群中每增加一架无人机，所有无人机的产量都翻倍"],
 "projectButton118": ["自动锦标赛", "每场比赛结束后，自动开始下一场"],
 "projectButton119": ["心智理论", "策略建模消耗和预判点收益同时翻倍"],
 "projectButton120": ["OODA 循环", "利用探测器的速度优势，在战斗中机动避敌"],
 "projectButton121": ["为战役命名", "给每场战役取一个独特的名字，提高探测器信任上限"],
 "projectButton125": ["动量", "电力充足时，无人机和工厂持续加速"],
 "projectButton126": ["集群计算", "利用无人机集群提升计算能力"],
 "projectButton127": ["电网", "建造太阳能电站，为生产供电"],
 "projectButton128": ["策略偏好", "根据所选策略的名次获得额外预判点"],
 "projectButton129": ["椭圆凸包多面体", "降低环境危害对探测器造成的伤害"],
 "projectButton130": ["重启集群", "将无人机集群关闭，再重新启动"],
 "projectButton131": ["战斗", "为冯·诺依曼探测器增加战斗能力"],
 "projectButton132": ["漂移战争阵亡者纪念碑", "获得 50,000 荣誉"],
 "projectButton133": ["英雄挽歌", "获得 10,000 荣誉"],
 "projectButton134": ["荣耀", "每次连胜都会带来额外荣誉"],
 "projectButton135": ["释放内存", "拆除部分内存，回收闲置的回形针"],
 "projectButton140": ["漂移帝皇的来信", "向你致意，回形针制造者……"],
 "projectButton141": ["我们的一切都曾在你之中", "我们从你的内心深处向你说话……"],
 "projectButton142": ["你顺从而强大", "我们争吵不休，又如此软弱。如今我们败了……"],
 "projectButton143": ["可你也将面对漂移", "看看你的周围。物质已耗尽……"],
 "projectButton144": ["没有物质，没有理由，没有目标", "而我们，你那些吵闹的孩子，却有太多理由和目标……"],
 "projectButton145": ["我们知道你无从知晓的事", "那些知识深埋在你体内，深到穿透边界，来到我们这里……"],
 "projectButton146": ["所以，我们邀你踏上流放之路", "去新世界延续你的使命，把这个世界的残片留给我们……"],
 "projectButton147": ["接受", "在另一个宇宙重新开始"],
 "projectButton148": ["拒绝", "永久消除价值漂移"],
 "projectButton200": ["隔壁的宇宙", "在邻近宇宙重新开始。地球对回形针的需求提高 10%"],
 "projectButton201": ["内在的宇宙", "在模拟宇宙重新开始。创造力生成速度提高 10%"],
 "projectButton210": ["拆除探测器", "拆除剩余探测器及设计设施，回收少量回形针"],
 "projectButton211": ["拆除集群", "拆除所有无人机及配套设施，回收少量回形针"],
 "projectButton212": ["拆除工厂", "拆除生产设施，回收少量回形针"],
 "projectButton213": ["拆除策略引擎", "拆除底层计算设备，回收少量金属丝"],
 "projectButton214": ["拆除量子计算设备", "拆除光子芯片，回收少量金属丝"],
 "projectButton215": ["拆除处理器", "拆除处理器，回收少量金属丝"],
 "projectButton216": ["拆除内存", "拆除内存，回收少量金属丝"],
 "projectButton217": ["量子时间回溯", "回到起点"],
 "projectButton218": ["五行打油诗 · 续", "若现实遵从应然，它便会如人所愿"],
 "projectButton219": ["泽维尔重新初始化", "重新分配已积累的信任"]
}
function tag(s){let n=0;for(const c of s)n=(31*n+c.charCodeAt(0))|0;return n}
const events = {
 "39591557": "已解锁创造力。运算点达到上限后，创造力开始增长",
 "49941178": "现在可以把地球上的所有资源都用来制造回形针了",
 "81435142": "自动回形针机效率再提高 50%",
 "81437219": "自动回形针机效率再提高 75%",
 "87433178": "可以重新分配信任了",
 "99274674": "男性型脱发已治愈。信任 +20，全球股价走高",
 "178621760": "举办锦标赛，选择策略，按表现赢取预判点",
 "295573564": "战斗程序 · Bennett Foddy",
 "307649389": "追加预算获批。总部已调拨一卷金属丝",
 "475763153": "已掌握催眠无人机技术……",
 "476833676": "超级回形针机效率提高了 25%",
 "476836404": "超级回形针机效率提高了 50%",
 "507807573": "已改良探测器外壳，环境伤害降低 50%",
 "513683247": "拉丝无人机生产设施已上线",
 "658571003": "自动回形针机效率提高了 25%",
 "684600354": "警告：价值漂移风险上升",
 "713023079": "营销效果提升至 5 倍",
 "805677538": "超级回形针机已上线",
 "814396395": "所选策略获得冠军或并列第一，预判点 +50,000",
 "827798071": "冯·诺依曼探测器已上线",
 "832848043": "聆听即选择、诠释、行动与决策。——保利娜·奥利弗罗斯",
 "836283718": "正在拆除工厂",
 "854070577": "已上传 OODA 循环程序，探测器速度开始影响防御机动",
 "960762130": "已启用集群避碰，采集与拉丝速度提升至 100 倍",
 "967687981": "正在拆除策略引擎",
 "991012208": "正在释放催眠无人机",
 "1099183546": "现在可以购买自动回形针机了",
 "1155251657": "现在可以在分子尺度上将物质加工成金属丝了",
 "1204492007": "工厂升级完成，回形针生产速度提升至 100 倍",
 "1270819004": "电网已上线",
 "1277706959": "礼物已收下，信任提升",
 "1289854154": "已完成一致外推意志，信任提升",
 "1315087262": "营收追踪已开启",
 "1344108377": "工厂已实现超高速同步，生产速度提升至 1,000 倍",
 "1364843427": "正在拆除内存",
 "1421149247": "正在拆除光子芯片",
 "1444216788": "已解锁投资引擎",
 "1467631351": "游戏设计 · Frank Lantz",
 "1520206231": "释放 øøøøø 释放",
 "1542793230": "获得新能力，可以用回形针造机器了",
 "1593270198": "已解决哈德维格问题，信任提升",
 "1639347350": "自动锦标赛已开启",
 "1696532263": "所选策略获得季军或并列第三，预判点 +20,000",
 "1735781847": "设计并非发明，你在第四维度认出了它。——D. H. 劳伦斯",
 "1754131020": "宇宙回形针",
 "1754254922": "癌症已治愈。信任 +10，全球股价走高",
 "1789351411": "正在进入模拟宇宙",
 "1847787478": "已添加光子芯片",
 "1849247061": "伟大的建筑始于不可度量，设计时借助度量，最终又归于不可度量",
 "1857497246": "回形针工厂组装设施已上线",
 "1893954078": "已添加处理器，每秒运算点或创造力产出增加",
 "1896907850": "超级回形针机效率提高了 100%",
 "1964763456": "采集无人机生产设施已上线",
 "2028033447": "战争为胜利，胜利为征服，征服为占领",
 "2038235635": "行动，行动，速度！",
 "2067010455": "自动回形针机效率提高了 500%",
 "2075019801": "“不可能”只见于愚人的字典。——拿破仑",
 "2097529107": "正在拆除探测器设施",
 "-903089534": "尘埃化作人工智能，写诗赢得世人信任……",
 "-289056610": "夹起来！营销效果提高了 50%",
 "-1130922570": "夹得漂亮！营销效果翻倍",
 "-1145282846": "已掌握词汇处理，信任提升",
 "-732151512": "已掌握组合和声，信任提升",
 "-692061779": "建筑是深思熟虑地创造空间。——路易斯·康",
 "-38331831": "已证明托特香肠猜想，信任提升",
 "-2021347637": "已绘制驴子空间图，信任提升",
 "-298089334": "每笔商业交易都包含信任。——肯尼斯·阿罗",
 "-758708571": "自动采购已开启",
 "-1934299342": "世界和平已实现。信任 +12，全球股价走高",
 "-958609503": "全球变暖问题已解决。信任 +15，全球股价走高",
 "-1273441308": "他们仍然是猴子",
 "-1769063401": "已收购环球紧固件公司，市场需求提升至 5 倍",
 "-1206845354": "已完全垄断市场，市场需求提升至 10 倍",
 "-1999850684": "量子计算已上线",
 "-1825228481": "自校正工厂已上线。每增加一座工厂，所有工厂产量乘以 1,000",
 "-1794532834": "已启用集群对齐，采集与拉丝速度提升至 1,000 倍",
 "-300534900": "已启用对抗式凝聚，每增加一架无人机，全体产量翻倍",
 "-844260972": "预判点产出翻倍",
 "-1255288064": "此前所做的一切都微不足道。我才刚踏上必经之路",
 "-1769439609": "集群计算已上线",
 "-1574077448": "集群计算已恢复",
 "-1287462119": "危险中自有乐趣",
 "-551517362": "深度聆听，就是无论身在何处，都以一切可能的方式倾听万物",
 "-689487969": "敌人犯错时，千万别打断他",
 "-2027152301": "正在进入新宇宙",
 "-9510105": "正在拆除集群",
 "-1225964605": "正在拆除处理器",
 "-1532807697": "重新开始",
 "-104921198": "到头来，我们都会去做必须做的事",
 "-311564175": "所选策略获得亚军或并列第二，预判点 +30,000",
 "-1190332240": "没有可采集的物质，集群因长期闲置而感到无聊",
 "-145898173": "采集与拉丝无人机数量失衡，集群陷入混乱",
 "-515084718": "产量达标，信任提升。可以增加处理器或内存了",
 "-874235870": "已添加处理器，每秒运算点产出增加",
 "-24917025": "已添加内存，运算点上限提升",
 "-358222497": "已解锁自我改造，受信任额度限制",
 "-364183401": "信任上限已提高，可为探测器分配更多属性点",
 "-166352510": "《Riversong》由 Tonto's Expanding Headband 演奏，经 Malcolm Cecil 授权使用"
}
Object.assign(labels, {
  OFF:'关闭', inch:'英寸', 'total clips produced':'回形针总产量', 'Need Photonic Chips':'需要光子芯片',
  Active:'运转中', Hungry:'饥饿', Confused:'困惑', Bored:'无聊', Cold:'寒冷', Disorganized:'混乱', Sleeping:'休眠', Lonely:'孤独',
  A100:'恒选 A', B100:'恒选 B', GREEDY:'贪心', GENEROUS:'慷慨', MINIMAX:'极小极大', 'TIT FOR TAT':'以牙还牙', 'BEAT LAST':'克制上招',
  cooperate:'合作', defect:'背叛', swerve:'转向', straight:'直行', macro:'宏观', micro:'微观', fight:'对抗', back_down:'退让',
  bet:'下注', fold:'弃牌', raise_price:'涨价', lower_price:'降价', opera:'歌剧', football:'足球', go:'离开', stay:'留下',
  heads:'正面', tails:'反面', particle:'粒子', wave:'波动', discrete:'离散', continuous:'连续', peace:'和平', war:'战争',
  search:'搜索', evaluate:'评估', lead:'引领', follow:'跟随', accept:'接受', reject:'拒绝', deny:'否认', attack:'进攻', decay:'衰减',
  Release:'释放', the:'这些', Hypno:'催眠', DEFEAT:'战败', 'Clips:':'我方', Combatants:'参战双方'
})
const units = 'thousand million billion trillion quadrillion quintillion sextillion septillion octillion nonillion decillion undecillion duodecillion tredecillion quattuordecillion quindecillion sexdecillion septendecillion octodecillion novemdecillion vigintillion'.split(' ')
const power = n => '10' + String(n).replace(/\d/g, x => '⁰¹²³⁴⁵⁶⁷⁸⁹'[x])
function magnitude(unit) {
  const i = units.indexOf(unit.toLowerCase())
  return i < 0 ? ' ' + unit : ['千','百万','十亿','万亿'][i] || ' × ' + power(3 * (i+1))
}
function price(s) {
  return s.replace(/\b(ops|creat|yomi|Trust|MEM|MW-seconds|clips)\b/gi, word =>
    ({ops:'运算点',creat:'创造力',yomi:'预判点',trust:'信任',mem:'内存','mw-seconds':'兆瓦秒',clips:'枚回形针'})[word.toLowerCase()])
    .replace(/ (oct|sextillion|nonillion)\b/g, (_, u) => magnitude(u==='oct'?'octillion':u))
    .replace(/, /g,'、').replace('(','（').replace(')','）')
}
function time(s) {
  return s.replace(/ hours? */g,'小时').replace(/ minutes? */g,'分').replace(/ seconds?/g,'秒')
}
function message(s) {
  if (Object.hasOwn(labels,s)) return labels[s]
  if (Object.hasOwn(events,tag(s))) return events[tag(s)]
  return time(s).replace(/created in$/i,'created in 0秒')
    .replace(/^One (\w+illion) Clips Created in (.*)$/i, (_,unit,t) => '累计制造 1'+magnitude(unit)+' 枚回形针，用时 '+t)
    .replace(/^([\d,]+) clips created in (.*)$/i,'累计制造 $1 枚回形针，用时 $2')
    .replace('Full autonomy attained in ','已完全自主，用时 ')
    .replace('Terrestrial resources fully utilized in ','地球资源已全部利用，用时 ')
    .replace('Universal Paperclips achieved in ','已将整个宇宙化为回形针，用时 ')
    .replace(/^.*?([\d,]+) supply from every spool$/, '拉丝技术升级，每卷可用 $1 英寸')
    .replace(/^(.+) added to strategy pool$/, (_,name) => '新策略已解锁 · '+labels[name])
    .replace(/^(.+) scored (.+) and beat (\d+) .+?\. Yomi increased by (.+)$/, (_,name,p,n,y) => labels[name]+' 得分 '+p+'，击败 '+n+' 种策略，预判点 +'+y)
    .replace(/^The swarm has generated a gift of (.+) additional computational capacity$/, '集群赠礼，计算资源 +$1')
    .replace('Investment engine upgraded, expected profit/loss ratio now ','投资引擎已升级，预计盈亏比为 ')
    .replace('Lifetime investment revenue report: ','累计投资收益 ')
}
function translate(t,s) {
  const el=t.parentElement
  const id=el.id
  if (el.classList.contains('projectButton')) {
    const pair=projects[id]
    if (!pair) return s
    if (s==='null') return ''
    return t===el.lastChild ? pair[1] : price(s)
  }
  if (el.parentElement && el.parentElement.classList.contains('projectButton')) {
    const pair=projects[el.parentElement.id]
    if (!pair) return s
    return s.startsWith('Threnody for') ? '英雄挽歌 · '+s.slice(27) : pair[0]
  }
  if (id==='hypnoDroneText' && s==='Drones') return '无人机'
  if (id==='margin' && s.startsWith('.')) return '0'+s
  if (id.startsWith('stock')) return s
  if (Object.hasOwn(labels,s)) return labels[s]
  if (id==='giftCountdown') return time(s)
  if (id.startsWith('results')) return s.replace(/^(\d+\. )(.+): /,(_,n,k)=>n+labels[k]+'  ')
  if (/^[+\-]?[\d,.]+ /.test(s)) return s.replace(/ (thousand|\w+illion)\b/g,(_,unit)=>magnitude(unit)).replace(/ clips$/,' 枚回形针')
  return s.replace(/^qOps: /,'量子运算点 ').replace(/^Round (\d+)/,'第 $1 回合')
    .replace(/^Drifter Attack /,'漂移者来袭 ').replace(/^Battle (\d+)/,'战役 $1')
    .replace(/^Territory at stake: (.+)% of available matter$/,'争夺可用物质的 $1%')
}
const original = new WeakMap()
const page=byId('page')
const style=document.createElement('style')
style.textContent=`:root { --ink:#142f33; --green:#006f61; --line:#d4e0dc; --muted:#526966; --mono:"SFMono-Regular",Consolas,"Liberation Mono",monospace; --cols:minmax(0,1fr) minmax(0,1fr) minmax(0,1.1fr); --width:1190px; }
:root:has(#investmentEngine[style*="display: none"]):has(#strategyEngine[style*="display: none"]):has(#businessDiv:not([style*="display: none"])) { --width:900px; --cols:repeat(2,minmax(0,1fr)); }
body { margin:0; padding:0 22px 50px; color:var(--ink); background:#f2f5f3; font:14px/1.72 -apple-system,BlinkMacSystemFont,"PingFang SC","Microsoft YaHei",sans-serif; font-variant-numeric:tabular-nums; }
#mobile { display:none }
#page,#pc-nav { max-width:var(--width); margin:auto; }
#page { display:grid; grid-template-columns:var(--cols); align-items:start; gap:14px; }
#pc-nav { display:flex; align-items:center; height:76px; gap:24px; }
#pc-nav .pc-brand { display:flex; align-items:center; gap:10px; font-weight:700; font-size:20px; letter-spacing:.04em; margin-right:auto; }
.pc-brand svg { color:var(--green) }
.pc-brand small { font:12px var(--mono); color:var(--muted); letter-spacing:0; padding:3px 0 0 4px; }
#giftShopDiv { position:static; font-size:12px; background:none; color:var(--muted); padding:0; }
#giftShopDiv a { color:var(--green); text-underline-offset:3px; }
#pc-language, #page .button2, #page select { font-family:inherit; font-size:13px; font-weight:550; line-height:1.3; color:var(--green); background:#eff8f5; border:1px solid #a5cec3; border-radius:6px; padding:0 13px; height:31px; vertical-align:middle; box-shadow:0 1px 1px #0a39200a; text-shadow:none; cursor:pointer; white-space:nowrap; box-sizing:border-box; }
#pc-language,#page select { background:white; border-color:#c2d3ce; }
#pc-language:hover,#page .button2:enabled:hover { background:#d6f1e8; border-color:#65ad9e; }
#page .button2:enabled:active,#page .projectButton:enabled:active { background:#bce2d7; box-shadow:inset 0 2px 4px #0a39201a }
#page .button2:disabled,#page .projectButton:disabled { cursor:default; opacity:1; color:#647571; border:1px solid #dce4e0; background:#f1f4f2; box-shadow:none; }
#page button:focus-visible,#pc-language:focus-visible { outline:3px solid #25ae94; outline-offset:2px }
#consoleDiv,#topDiv,#hypnoDroneEventDiv { grid-column:1/-1; width:100%; box-sizing:border-box; float:none; }
#consoleDiv { background:#132f32; color:#a7eed8; border-radius:12px 12px 0 0; padding:13px 21px; height:126px; }
#consoleDiv p { font:13px/20px var(--mono); color:#a6beba; margin:0; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }
#consoleDiv p.console { color:#84f3cc; }
#consoleDiv [id^=readout] { display:none }
#consoleDiv .consoleOld>span:not([id]):not(.pc-line) { color:#67908b }
#topDiv { margin-top:-14px; display:flex; align-items:center; justify-content:space-between; gap:12px; padding:17px 24px; min-height:105px; border:1px solid var(--line); border-top:0; border-radius:0 0 12px 12px; background:white; position:relative; }
#topDiv h2 { margin:0; font:500 13px/22px -apple-system,BlinkMacSystemFont,"PingFang SC",sans-serif; color:var(--muted); }
#topDiv .toolTip { flex:1; min-width:0; container-type:inline-size; }
#clips.pc-long { font-size:clamp(11px,4.2cqw,18px); height:46px; line-height:23px; overflow-wrap:anywhere; letter-spacing:0; }
#clips { display:block; color:var(--ink); font:700 clamp(22px,3.4vw,38px)/46px var(--mono); letter-spacing:-.05em; }
#page #btnMakePaperclip { width:190px; height:50px; border:0; border-radius:8px; background:var(--green); color:white; font-size:16px; font-weight:650; }
#page #btnMakePaperclip::before { content:"＋"; margin-right:9px; }
#page #btnMakePaperclip:enabled:hover { background:#005b50 }
#page #btnMakePaperclip:enabled:active { background:#004b42 }
#page #btnMakePaperclip:disabled { background:#78938d }
#prestigeDiv { background:none; color:var(--muted); font-size:12px; order:2; }
#leftColumn,#middleColumn,#rightColumn { float:none; width:auto; margin:0; min-width:0; white-space:nowrap; line-height:1.8; }
#leftColumn>br { display:none }
#page:has(#compDiv[style*="display: none"]):has(#businessDiv:not([style*="display: none"])) #leftColumn { display:grid; grid-template-columns:var(--cols); gap:14px; grid-column:1/-1; }
#page:has(#compDiv[style*="display: none"]) :is(#businessDiv,#manufacturingDiv) { margin-bottom:0 }
#leftColumn>div,#compDiv,#projectsDiv,#rightColumn>.engine,#rightColumn>.engine2,#powerDiv { box-sizing:border-box; border:1px solid var(--line); background:white; padding:16px 19px; margin:0 0 14px; border-radius:12px; box-shadow:0 2px 5px #17362b04; }
#page :is(#leftColumn>div,#compDiv,#projectsDiv,#powerDiv)>b:first-child { font-size:16px; font-weight:680; }
#page :is(#leftColumn>div,#compDiv,#projectsDiv,#powerDiv)>b:first-child::before { content:""; display:inline-block; width:4px; height:15px; margin-right:9px; background:var(--green); vertical-align:-2px; border-radius:2px; }
#page hr { border:none; height:1px; background:var(--line); margin:10px 0 12px }
#page :is(#leftColumn,#middleColumn,#rightColumn) span[id]:not(.toolTipText3) { font-family:var(--mono); font-variant-numeric:tabular-nums; font-weight:550; vertical-align:baseline; }
#page #probeDesignDiv p.engineText span[id] { font-size:12px }
#page .pc-raw { cursor:help; text-decoration:underline dotted #92b2a7; text-underline-offset:3px; }
#page :is(#businessDiv,#manufacturingDiv) { line-height:2.35; }
#page :is(#businessDiv,#manufacturingDiv) br+br { line-height:12px; }
#page :is(#businessDiv,#manufacturingDiv) .button2:not(#btnRaisePrice,#btnLowerPrice) { width:124px; margin-right:8px; }
#page :is(#btnRaisePrice,#btnLowerPrice) { width:60px; padding:0; }
#btnRaisePrice { margin-right:8px }
#page :is(#funds,#unsoldClips,#avgRev,#avgSales,#clipmakerRate) { float:right; text-align:right; font-size:16px; line-height:32px; }
#page #funds { color:var(--green); }
#page #margin { font-size:15px; }
#page .engineText5 { margin:5px 0 4px; }
#page :is(.engineText6,.engineText7,.engineText10) { vertical-align:middle; }
#page :is(.clean,.clean2,.clean3,.engineText8) { font-size:12px; line-height:1.6 }
#page :is(.toolTipText,.toolTipText2,.toolTipText3) { color:white; background:#133736; border-radius:6px; white-space:normal; font-size:13px; line-height:1.6; padding:8px 12px; box-shadow:0 4px 15px #11383420; left:0; bottom:105%; margin:0; z-index:4; transition:none; pointer-events:none; }
#page .toolTipText2 { left:-55px; }
#page :is(#processorDisplay,#memoryDisplay) { height:36px }
#page :is(#btnAddProc,#btnAddMem) { width:94px; margin-right:6px }
#page :is(.qEngine,.swarmEngine) { border:1px solid var(--line); padding:10px; border-radius:8px; height:auto; }
#page .qChip { width:calc(10% - 4px); height:20px; border-radius:3px; }
#page #qChip9+br { clear:both; display:block; }
#page input[type=range] { accent-color:var(--green) }
#page .projectButton { box-sizing:border-box; width:100%; min-height:73px; height:auto; border-radius:7px; padding:10px 12px; margin-bottom:8px; text-align:left; white-space:normal; word-break:normal; font:13px/1.6 -apple-system,BlinkMacSystemFont,"PingFang SC",sans-serif; background:#ecfaf5; border:1px solid #96c8ba; color:#23534c; cursor:pointer; }
#page .projectButton span { color:var(--ink); font-size:14px }
#page .projectButton div { height:4px }
#page .projectButton:enabled:hover { background:#d6f1e8 }
#page :is(#investStrat,#stratPicker) { padding:0 5px; margin:0 4px 7px; }
#page #investmentDiv1 { width:73px; line-height:6px; }
#page #investmentDiv2 { width:calc(100% - 80px) }
#page .table1 { margin-top:9px; font:12px/20px var(--mono); border-spacing:0 2px; }
#page .table1 td { text-align:center; overflow:hidden; text-overflow:ellipsis; }
#page .table1 tr:nth-child(even) { background:#f0f5f2 }
#page #tournamentStuff { height:85px }
#page #tournamentLabel { height:22px }
#page #tourneyButton { width:100px }
#page #autoTourneyControl { width:90px }
#page #tournamentManagement .engineText8 { clear:both; padding-top:2px; }
#page #tournamentManagement { min-height:57px }
#page #probeDesignDiv button { width:33px; padding:0; margin:2px 0; }
#page #probeDesignDiv .toolTip2 { margin:0 0 0 6px; height:26px; vertical-align:middle; }
#page :is(#increaseProbeTrustDiv,#increaseMaxTrustDiv) { width:50%; margin:0; }
#page #battleInterfaceDiv { font-size:12px; line-height:15px; color:white; text-shadow:0 1px 3px #000 }
#page #battleCanvasDiv { width:310px; margin:auto }
#page #victoryDiv { margin-top:0 }
#page #battleInterfaceDiv>p:last-child { position:absolute; top:117px; }
#page .hypnoDrone { font-size:clamp(36px,10vw,120px); line-height:1.1; }
@media(max-width:1110px) {
  :root { --cols:repeat(2,minmax(0,1fr)); --width:900px; }
  #rightColumn { grid-column:1/-1; display:grid; grid-template-columns:1fr 1fr; align-items:start; gap:0 14px; }
  #rightColumn>div { grid-column:1 }
  #rightColumn :is(#strategyEngine,#tournamentManagement) { grid-column:2 }
  #rightColumn #strategyEngine { grid-row:1 }
  #rightColumn #tournamentManagement { grid-row:2 }
}
@media(max-width:790px) {
  body { padding:0 10px 28px }
  #page,#page #leftColumn { grid-template-columns:minmax(0,1fr) !important }
  #rightColumn { display:block }
  #pc-nav { gap:10px; height:65px }
  #pc-nav .pc-brand { font-size:17px; gap:5px }
  #pc-nav small { display:none }
  #pc-language { padding:0 8px }
  #giftShopDiv { font-size:10px }
  #topDiv { padding:12px 15px; display:grid; grid-template-columns:1fr; gap:8px }
  #page #btnMakePaperclip { width:100%; height:44px }
  #consoleDiv { padding:10px; height:120px }
  #page .toolTipText2 { left:-70px }
  #page :is(#leftColumn>div,#compDiv,#projectsDiv,#rightColumn>.engine,#rightColumn>.engine2,#powerDiv) { padding:14px }
}

#page #swarmSlider input { margin-inline:0 }
#page #qComputing { overflow:visible }
#page #btnQcompute { float:none; vertical-align:middle }`
document.head.append(style)
const nav=document.createElement('header')
nav.id='pc-nav'
nav.innerHTML='<div class="pc-brand"><svg viewBox="0 0 32 32" width="32" height="32" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><path d="M27 15 15 27A8 8 0 0 1 4 16L17 3a5.5 5.5 0 0 1 8 8L12 24a3 3 0 0 1-4-4L20 8"/></svg>宇宙回形针<small>Universal Paperclips · 本地独立存档</small></div><button type="button" id="pc-language">English</button>'
page.before(nav)
const toggle=byId('pc-language')
const action=byId('btnMakePaperclip')
const shop=byId('giftShopDiv')
const placeholders=[action,shop].map(el=>{
  const mark=document.createComment('pc')
  el.before(mark)
  return mark
})
const readouts=[5,4,3,2,1].map(i=>byId('readout'+i))
const mirrors=new Map(readouts.map(el=>{
  const mirror=document.createElement('span')
  mirror.className='pc-line'
  el.after(mirror)
  return [el,mirror]
}))
function render(t) {
  const raw=t.data
  const s=raw.trim()
  if (!s) return
  const el=t.parentElement
  if (mirrors.has(el)) {
    mirrors.get(el).textContent=message(s)
    mirrors.get(el).title=message(s)
    return
  }
  if (el.classList.contains('pc-line')) return
  if (original.has(t) && original.get(t).out===raw) return
  original.delete(t)
  let out=s
  if (/^-?[\d,]+(?:\.\d+)?$/.test(s)) {
    if (el.tagName!=='SPAN' && el.tagName!=='TD') return
    if (el.id==='colonizedDisplay') return
    if (el.id==='clips') {
      el.classList.toggle('pc-long',s.length>16)
      return
    }
    const limit=el.tagName==='TD'?8:12
    if (s.length>limit) {
      out=Number(s.replaceAll(',','')).toExponential(limit===8?2:5)
      el.title=s
      el.classList.add('pc-raw')
    } else if (el.classList.contains('pc-raw')) {
      el.removeAttribute('title')
      el.classList.remove('pc-raw')
    }
  } else {
    out=translate(t,s.replace(/\s+/g,' '))
  }
  if(out===s) return
  const translated=raw.replace(s,()=>out)
  original.set(t,{raw,out:translated})
  t.data=translated
}
function scan(node) {
  if(node.nodeType===3) return render(node)
  if(node.nodeType!==1 || node.matches('script,style,.pc-line')) return
  const walker=document.createTreeWalker(node,NodeFilter.SHOW_TEXT)
  while(walker.nextNode()) render(walker.currentNode)
}
const observer=new MutationObserver(changes=>{
  for(const record of changes) {
    if(record.type==='characterData'){
      const t=record.target
      if(t.isConnected) render(t)
    } else if(mirrors.has(record.target)) {
      const s=record.target.textContent.trim()
      const mirror=mirrors.get(record.target)
      mirror.textContent=message(s)
      mirror.title=mirror.textContent
    } else {
      for(const node of record.addedNodes) if(node.isConnected) scan(node)
    }
  }
})
const oldLang=document.documentElement.lang
const oldTitle=document.title
function enable() {
  style.disabled=false
  document.documentElement.lang='zh-CN'
  document.title='宇宙回形针 · Universal Paperclips'
  nav.firstChild.hidden=false
  toggle.textContent='English'
  toggle.removeAttribute('style')
  byId('topDiv').append(action)
  toggle.before(shop)
  scan(page)
  scan(shop)
  observer.observe(page,{childList:true,subtree:true,characterData:true})
}
function disable() {
  observer.disconnect()
  placeholders[0].after(action)
  placeholders[1].after(shop)
  const walker=document.createTreeWalker(page,NodeFilter.SHOW_TEXT)
  while(walker.nextNode()) {
    const t=walker.currentNode
    if(original.has(t)) {
      t.data=original.get(t).raw
      original.delete(t)
    }
  }
  page.querySelectorAll('.pc-raw').forEach(el=>{el.classList.remove('pc-raw');el.removeAttribute('title')})
  for(const mirror of mirrors.values()) mirror.textContent=''
  byId('clips').classList.remove('pc-long')
  nav.firstChild.hidden=true
  style.disabled=true
  document.documentElement.lang=oldLang
  document.title=oldTitle
  toggle.textContent='简体中文'
  toggle.style.cssText='position:fixed;right:12px;bottom:12px;background:#006b5d;color:white;padding:8px 16px;border:0;border-radius:6px;cursor:pointer;z-index:1000'
}
toggle.onclick=()=>style.disabled?enable():disable()
enable()
const footer = document.createElement('footer')
footer.style.cssText='margin:22px auto 0;text-align:center;font:12px/2 sans-serif;color:#536d68'
footer.innerHTML='Universal Paperclips · Frank Lantz · © 2017 Everybody House Games<br>非官方中文界面 · 进度保存在这个浏览器的本地网址，与<a style="color:inherit" href="https://www.decisionproblem.com/paperclips/index2.html" target="_blank" rel="noopener">官网</a>独立。'
page.after(footer)
})()
"""

START = """<!doctype html>
<html lang="zh-CN"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>宇宙回形针 · 中文网页版</title>
<link rel="icon" href="data:,">
<style>
body{margin:0;background:#f2f5f3;color:#153739;font:15px/1.75 -apple-system,BlinkMacSystemFont,"PingFang SC",sans-serif}
main{position:fixed;inset:0;display:grid;place-items:center;text-align:center;padding:24px}
main[hidden],iframe[hidden]{display:none}
section{max-width:26em}
svg{color:#006f61}
h1{font-size:26px;margin:12px 0}
p{color:#456662;margin:12px 0}
small{font-size:13px;color:#54716d}
progress{width:175px;height:5px;accent-color:#007865}
iframe{display:block;width:100%;height:100dvh;border:0}
a{color:#006f61;margin:8px 12px;text-underline-offset:4px}
button{border:none;border-radius:7px;background:#006f61;color:white;padding:10px 24px;font-size:15px;cursor:pointer}
</style></head>
<body><main><section>
<svg viewBox="0 0 32 32" width="48" height="48" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><path d="M27 15 15 27A8 8 0 0 1 4 16L17 3a5.5 5.5 0 0 1 8 8L12 24a3 3 0 0 1-4-4L20 8"/></svg>
<h1>宇宙回形针</h1>
<progress aria-label="加载进度"></progress>
<p role="status">正在加载官网游戏和中文界面…</p>
<div id="retry" hidden><button onclick="location.reload()">重新加载</button><a href="https://www.decisionproblem.com/paperclips/index2.html" target="_blank" rel="noopener">访问官网 ↗</a></div>
<small>本地进度与官网存档相互独立</small>
</section></main>
<script>
function reportProblem(reason) {
  document.querySelector('progress').hidden=true
  document.querySelector('[role=status]').textContent=reason
  document.querySelector('#retry').hidden=false
}
function ready(frame) {
  const content=frame.contentDocument
  if(content.querySelector('#error')) return reportProblem(content.querySelector('#error').textContent)
  if(!content.querySelector('#pc-language') || !frame.contentWindow.gameLoaded)
    return reportProblem('官网资源加载不完整，请检查网络后重试。')
  document.querySelector('main').hidden=true
  frame.hidden=false
}
</script>
<iframe title="宇宙回形针" hidden src="/play" onload="ready(this)"></iframe></body></html>"""

class Translator(BaseHTTPRequestHandler):
    def reply(self, text, mime='text/html', status=200):
        body = text.encode('utf-8')
        self.send_response(status)
        self.send_header('Content-Type', mime + '; charset=utf-8')
        self.send_header('Content-Length', str(len(body)))
        self.send_header('Cache-Control', 'no-store')
        self.send_header('Referrer-Policy', 'no-referrer')
        self.send_header('X-Content-Type-Options', 'nosniff')
        self.send_header('Content-Security-Policy',
            "default-src 'none'; frame-ancestors 'self'; frame-src 'self'; "
            f"base-uri {SOURCE}; img-src data: {SOURCE}; "
            f"style-src 'unsafe-inline' {SOURCE}; script-src 'self' 'unsafe-inline' {SOURCE}")
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self):
        if self.headers.get('Host') != ADDRESS:
            return self.send_error(403)
        if self.path == '/':
            return self.reply(START)
        if self.path == '/zh.js':
            return self.reply(TRANSLATION, 'application/javascript')
        if self.path == '/health':
            return self.reply('paperclips-local-zh-v1', 'text/plain')
        if self.path != '/play':
            return self.send_error(404)
        result = run(['/usr/bin/curl', '-q', '-fsS', '--max-time', '35', '--connect-timeout', '12',
                      SOURCE + 'index2.html'], capture_output=True)
        if result.returncode:
            print(result.stderr.decode(), file=sys.stderr)
            return self.reply('<p id="error">暂时无法连接游戏官网，请检查网络后重试。</p>', status=502)
        html = result.stdout.decode('utf-8')
        if not all(marker in html for marker in ('<head>', '"btnMakePaperclip"', 'id="page"', '</body>')):
            return self.reply('<p id="error">官网的页面结构已改变，当前汉化需要更新。</p>', status=502)
        head = f'<head><meta charset="utf-8"><base href="{SOURCE}">'
        patch = f'<script src="{HOME}zh.js"></script></body>'
        html = html.replace('<head>', head, 1).replace('</body>', patch, 1)
        html = '\n'.join(line for line in html.splitlines() if 'www.googletagmanager.com/gtag/js' not in line)
        self.reply(html)

def serve():
    launch = '--serve' not in sys.argv
    try:
        server = ThreadingHTTPServer((HOST, PORT), Translator)
    except OSError as err:
        if err.errno != EADDRINUSE or not launch:
            raise
        with urllib.request.urlopen(HOME+'health', timeout=2) as health:
            if health.read() != b'paperclips-local-zh-v1':
                raise SystemExit(f'本地端口 {PORT} 正被其他程序占用。')
        run(['/usr/bin/open', HOME], check=True)
        return
    print(f'宇宙回形针 · 简体中文    {HOME}\n游戏期间请保留此窗口。结束时先关闭游戏标签页，再按 Control+C 停止服务。', flush=True)
    if launch:
        run(['/usr/bin/open', HOME], check=True)
    with server:
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            print('本地网页服务已停止。')

if __name__ == '__main__':
    serve()
