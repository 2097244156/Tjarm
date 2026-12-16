# MeArm 官方参考资料

本目录用于 TJArm 设计调研。原项目： [MeArm/MeArm](https://github.com/MeArm/MeArm)，固定版本： [35398456ff3f1cded211198909bcd571d86102b3](https://github.com/MeArm/MeArm/tree/35398456ff3f1cded211198909bcd571d86102b3)。

`upstream/` 是 Git 子模块，包含官方完整硬件源文件及装配资料，不是 TJArm 自己设计的零件。下载：
```sh
git clone --recurse-submodules https://github.com/2097244156/Tjarm.git
# 已有仓库则执行：
git submodule update --init --recursive
```

## 重点参考

| 资料 | 官方链接 | 用途 |
| --- | --- | --- |
| V1.0 激光切割图 | [DXF](https://github.com/MeArm/MeArm/blob/35398456ff3f1cded211198909bcd571d86102b3/hardware/Robot%20Chassis/v1/MeArmV1.0.dxf) | 无专用PCB的原型 |
| V1.1 激光切割图 | [DXF](https://github.com/MeArm/MeArm/blob/35398456ff3f1cded211198909bcd571d86102b3/hardware/Robot%20Chassis/v1/MeArmV1.1.dxf) | 结构与孔位参考 |
| V1.0 装配手册 | [PDF](https://github.com/MeArm/MeArm/blob/35398456ff3f1cded211198909bcd571d86102b3/docs/MeArm_Instructions1_0.pdf) | 装配次序及舵盘连接 |
| V3.0 激光切割图 | [DXF](https://github.com/MeArm/MeArm/blob/35398456ff3f1cded211198909bcd571d86102b3/hardware/Robot%20Chassis/v3/MeArmV3.dxf) | 无弹性带的改进版本 |
| V3.0 装配手册 | [PDF](https://github.com/MeArm/MeArm/blob/35398456ff3f1cded211198909bcd571d86102b3/docs/MeArm_Instructions3_0.pdf) | 改进版装配 |
| Arduino 控制库 | [MeArm-Arduino](https://github.com/MeArm/MeArm-Arduino) | 逆运动学与舵机控制参考（外部链接，未纳入子模块） |

## 使用与许可

官方 README 声明硬件为 [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/)，其他代码为 Beerware，图片另有非商业限制。具体以原文件和官方声明为准；若改编硬件文件，应标注 MeArm 作者及修改，并按相应许可分发；不将其原始设计或改编设计冒充独立原创。原项目完整文件通过子模块获取，未直接复制第三方图片。TJArm 的自有 CAD 与方案在 `cad/`、`design/`，当前未完成制造验证。

优先参考 V1.x 的无专用 PCB 结构（匹配 Arduino UNO 与独立供电），再参考 V3 的装配改进。禁止把 MeArm 原图直接当 TJArm 最终加工图。
