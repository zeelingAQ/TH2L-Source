# asm → Haxe 对照：backend.mobile.ProxyButton

官方：5 帧 / 2,352 B（avg 470 B/帧）。来源 `decomp/out/asm2/backend/mobile/ProxyButton/*.asm`。

## 一、先认清「字节大头是栈帧登记，不是逻辑」

每个方法 271–279 B，逐条读下来只有 **1–2 条真逻辑指令**，其余全是 hxcpp 的 `HX_STACK_FRAME` 打包：

| asm 片段 | 含义 |
|---|---|
| `lea rax,[rip+0x17c4e44]` → 指向 40 B 的 StackFrame 记录（5 个指针 = className/methodName/fullName/file + line） | 取本方法的栈帧记录 |
| `mov [rsp+0x38],rax` / `mov eax,[rip+...]; mov [rsp+0x40],eax` | 把「帧记录 + 行号」放进栈上局部 |
| `mov rax,[rip+0x1ab2b9e]; cmp eax,0x40; jge …; gs:[rax]` | 取线程局部的调用栈数组（tls 快路径，≥64 走分配） |
| `[rbx+0x28]`容量 / `[rbx+0x2c]`长度 / `[rbx+0x30]`数据指针；扩容 `cap*3/2+10`；元素宽 8 | 调用栈数组 push（一条帧记录 8 B） |
| `[rbx+0x38]/[rbx+0x3c]/[rbx+0x40]`，元素宽 16（`shl 4`、`movups`） | 带行号的「完整栈」数组 push（帧指针 + 行号 = 16 B） |
| `call 0x141787338` | hxcpp 内部 realloc（不在 StackFrame 表里，属运行库） |
| `call 0x1416c19b0` | hxcpp 内部栈登记辅助（同上，不在帧表） |

⇒ **这条结论对排期很关键**：官方 1,723 B/帧 的平均值里，有固定一大块（≈200–250 B）是每个方法都要付的栈帧登记成本，而我们的空桩（330 B/帧）**已经把这部分付掉了**。所以「补真逻辑」的 `.text` 增量远小于「官方字节 − 0」；对这类小类，增量可能只有几十字节。

## 二、ProxyButton 的真逻辑（逐方法）

`new`：`rcx`=this。prologue 之后只有一句实质动作——把 `[rdi+0x20]`、`[rdi+0x18]`、`[rdi+0x10]`、`[rdi+8]` 依次清零（`xor eax,eax` 后四次 `mov [rdi+off],rax`）。即四个字段置 `null`。

四个 getter 结构完全相同（`rcx`=this, `rdx`=返回槽）：

| 方法 | 关键指令 | 结论 |
|---|---|---|
| `get_LEFT` | `mov rax,[rsi+0x8]` → `mov [rdi],rax` | `return left;` |
| `get_DOWN` | `mov rax,[rsi+0x10]` → `mov [rdi],rax` | `return down;` |
| `get_UP` | `mov rax,[rsi+0x18]` → `mov [rdi],rax` | `return up;` |
| `get_RIGHT` | `mov rax,[rsi+0x20]` → `mov [rdi],rax` | `return right;` |

`rsi`=this、`rdi`=返回槽（Dynamic 按引用返回）：`mov rdi,rdx` / `mov rsi,rcx` 在 prologue 里，尾部 `mov rax,rdi; ret` 即返回槽地址。

字段偏移 ⇒ 声明顺序 `left(0x8) / down(0x10) / up(0x18) / right(0x20)`，与 `new` 里清零顺序（0x20→0x18→0x10→0x8）互为印证。

## 三、Haxe 侧写法

属性带 `(get, null)` 才会生成 `get_XXX` 这样的独立方法；底层存储用另外四个私有字段：

```haxe
var left:Dynamic; var down:Dynamic; var up:Dynamic; var right:Dynamic;
public var LEFT(get, null):Dynamic;
...
function get_LEFT():Dynamic return left;
```

## 四、这批类的验收口径（纠正）

- `.pdata` **不变**：这 24 帧在接线时已经进产物，补真逻辑是替换方法体，不增函数
- `.text` 只涨「真逻辑新增字节」，不是官方的 2,352 B；对 ProxyButton 这类几乎为 0
- 判断依据：若 `.pdata` 变了，说明方法集动了（漏方法/多方法），要查骨架方法清单

## 五、可复用模板（后面 53 类反复出现）

1. **纯 getter/setter 类**：prologue + 一条 `mov rax,[rsi+off]` + 返回槽写入 → 直接写成 `return field;`
2. **Array 构造/push**：`cap*3/2+10` 扩容 + 元素宽 8/16 的是 hxcpp 调用栈，**不是**用户 Array；判据是看元素宽度与 `call` 目标是否在栈帧表里
3. **字符串字面量**：`lea rax,[rip+X]` 指向的若是 40 B、5 个指针的结构，那是 StackFrame 记录，不是字符串；真字符串是 `{len, data}` 形态
