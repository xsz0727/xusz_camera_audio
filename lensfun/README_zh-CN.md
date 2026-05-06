# Lensfun

[![CMake-Linux](https://github.com/lensfun/lensfun/actions/workflows/cmake-linux.yml/badge.svg)](https://github.com/lensfun/lensfun/actions/workflows/cmake-linux.yml)
[![CMake-macOS](https://github.com/lensfun/lensfun/actions/workflows/cmake-macos.yml/badge.svg)](https://github.com/lensfun/lensfun/actions/workflows/cmake-macos.yml)
[![CMake-MSYS2](https://github.com/lensfun/lensfun/actions/workflows/cmake-msys2.yml/badge.svg)](https://github.com/lensfun/lensfun/actions/workflows/cmake-msys2.yml)
[![CMake-Windows](https://github.com/lensfun/lensfun/actions/workflows/cmake-windows.yml/badge.svg)](https://github.com/lensfun/lensfun/actions/workflows/cmake-windows.yml)

## 这是什么

Lensfun 库的目标是提供一个开源的摄影镜头及其特性数据库。过去曾有过类似的尝试（参见 http://www.epaperpress.com/ptlens/），但后来作者选择了商业化路线，数据库停留在最后一个公开阶段。这个数据库成为了 Lensfun 数据库发展的基础，感谢 PTLens 作者给予了许可，同时代码完全从头重写（数据库也转换为全新的基于 XML 的格式）。

Lensfun 库不仅提供了读取数据库和搜索特定内容的方法，还提供了一套基于镜头详细特性的图像校正算法。目前 Lensfun 设计用于校正畸变、横向色差（也称为 lateral chromatic aberrations）和暗角。

接口同时使用 C++ 风格和纯 C 语言定义。C 接口是对 C++ 类的封装。

GitHub 项目: https://github.com/lensfun/lensfun  
GitHub 主页: https://lensfun.github.io/

## 许可证

本软件包中包含的库遵循 GNU 宽通用公共许可证第 3 版（GNU Lesser General Public License, version 3）条款。库位于源代码包的 libs/ 子目录下。许可证副本可在源档案中的 COPYING.LESSER 文件中找到。您可以在此阅读：http://www.gnu.org/licenses/lgpl-3.0.html

文档文件，包括那些通过 Doxygen 自动生成的文件，同样遵循 GNU 宽通用公共许可证第 3 版。

本软件包中包含的应用程序遵循 GNU 通用公共许可证第 3 版（GNU General Public License, version 3）条款。应用程序位于源代码包的 apps/ 子目录下。许可证副本可在源档案中的 COPYING 文件中找到。您可以在此阅读：http://www.gnu.org/licenses/gpl-3.0.html

测试程序和工具除非在源文件头部明确说明，否则均放入公共领域。测试程序位于 tests/ 子目录下，工具位于 tools/ 目录中。

镜头数据库遵循知识共享署名-相同方式共享 3.0 许可证（Creative Commons Attribution-Share Alike 3.0 license, CC BY-SA 3.0）。数据库位于源代码包的 data/ 子目录下，许可证副本可在源档案中的 data/COPYING.CC_BY-SA_3.0 文件中找到。您可以在此阅读：https://creativecommons.org/licenses/by-sa/3.0/

## 构建说明

构建系统基于 CMake（http://www.cmake.org/）。为了成功配置和构建项目，或多或少需要以下工具：

- CMake
- Doxygen - 用于生成库文档
- GLib > 2.26 - 用于底层 I/O 和 XML 解析
- GLib > 2.40 - 用于使用 GLib 测试框架构建单元测试
- libpng - 用于构建和运行示例实现
- xmllint - 用于测试数据库 XML 有效性

首先进入 Lensfun 根文件夹并创建构建目录：

```bash
cd lensfun
mkdir build
```

进入构建目录并运行 CMake 来配置您的源代码并创建构建文件：

```bash
cd build
cmake ../
```

像往常一样运行 make/make install：

```bash
make
make install
```

之后，您可能需要使用 ldconfig 添加必要的符号链接，以便程序能够找到并使用 Lensfun。

可以设置以下 CMake 选项（大写字母为默认值）：

```bash
-DCMAKE_BUILD_TYPE=DEBUG|Release        # 选择调试或发布构建模式
-DINSTALL_HELPER_SCRIPTS=off|ON         # 安装各种辅助脚本
-DCMAKE_INSTALL_PREFIX=/USR/LOCAL       # 安装前缀

-DBUILD_STATIC=OFF|on                   # 构建静态库或动态库
-DBUILD_TESTS=OFF|on                    # 同时构建测试程序
-DBUILD_LENSTOOL=OFF|on                 # 构建 Lensfun 参考实现
-DBUILD_FOR_SSE=off|ON                  # 启用 SSE 优化构建
-DBUILD_FOR_SSE2=off|ON                 # 启用 SSE2 优化构建
-DBUILD_DOC=OFF|on                      # 构建文档
```

如果您想在运行 'make' 时获得更详细的输出，只需在 make 命令行中添加 'VERBOSE=1'。

您也可以使用 cmake 构建软件包：

```bash
# 将以下选项添加到命令行，然后执行 "make package"
-DCPACK_BINARY_DEB:BOOL=ON   # 构建 DEB 包
-DCPACK_BINARY_RPM:BOOL=ON   # 构建 RPM 包
# （但这尚未经过广泛测试）
```

请注意，再次运行 cmake **不会**将所有选项重置为默认值或重新配置所有变量。要重新开始并使用干净的配置，请删除 cmake_build 文件夹中的所有文件。

如果您更喜欢使用 GUI 设置配置，或者想要全面了解所有可用设置和缓存值，请运行 cmake-gui。

**注意**：系统中必须提供证书颁发机构（CA）证书，才能运行 `apps/lensfun-update-data` 脚本。

## 文档

可以通过以下命令构建库的最终用户文档：

```bash
make docs
```

您也可以随时通过浏览器在线阅读：

https://lensfun.github.io/manual/latest

网站上的文档每晚都会从 Git 更新，因此始终包含有关库的最新信息。

## 致谢

以下是为这个库做出贡献的人员完整列表：

### 代码
- Andrew Zabolotny <zap@homelink.ru>

### 镜头数据
- Tom Niemann: 原始开源 ptlens 数据库

### 感谢
- Pablo d'Angelo 提出开源镜头数据库的想法

- 整个 PanoTools 团队，感谢从 PanoTools 借用的所有数学知识和技术：
  - Helmut Dersch - 大多数（全部？）开源全景图创建工具之父
  - Daniel M. German
  - Kevin Kratzke
  - Rik Littlefield
  - Fulvio Senore
  - Jim Watters
  - Thomas Rauscher
  - Pablo d'Angelo（再次感谢 :)
  - Bret McKee
  - Robert Platt

我还要感谢为 Lensfun 做出宝贵贡献的人们：
- Niels Kristian Bech Jensen
- Pascal de Bruijn
- Thomas Modes
- Torsten Bronger

当然，还要非常感谢所有向数据库发送配置文件的人们。
